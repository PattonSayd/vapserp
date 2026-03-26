# VapsERP Platform Guide

This single document covers how the platform is built and deployed (GitLab CI/CD), how the runtime stack is composed (docker-compose), how Traefik routes traffic and TLS, and how metrics and logs are collected. It also explains APK delivery for the mobile app.

## Overview

Codebase components:

- Backend: Spring Boot 3.x (+ PostgreSQL)
- Frontend: Next.js + TypeScript
- Mobile: Flutter (Android APK)
- Reverse Proxy: Traefik v3 (runtime)
- Container Registry: GitLab Container Registry
- CI/CD: GitLab CI/CD

Key files:

- .gitlab-ci.yml — CI/CD pipeline definition
- docker-compose.yml — Production runtime stack
- monitoring/ — Prometheus, Loki, Promtail, Grafana config
- traefik/ — Traefik static and dynamic config + htpasswd

---

## CI/CD Pipeline (.gitlab-ci.yml)

Stages: test → integration → build → deploy

- test
  - test_backend (image: eclipse-temurin:21-jdk)
    - Runs Gradle tests in backend, publishes JUnit reports from backend/build/test-results/test/*.xml.
  - test_webfrontend (image: node:20)
    - Installs dependencies and builds the Next.js app.

- integration
  - integration_test_backend (image: eclipse-temurin:21-jdk, Postgres 15 service)
    - Starts a temporary Postgres, builds the backend, runs it with --spring.profiles.active=ci, polls http://localhost:8080/actuator/health until healthy, then exits.
    - Validates application ↔ database integration in CI.

- build (main branch only)
  - build_images (image: docker:27)
    - Builds and pushes two images to the registry:
      - $CI_REGISTRY_IMAGE/backend:$CI_COMMIT_SHA and :latest (context ./backend)
      - $CI_REGISTRY_IMAGE/frontend:$CI_COMMIT_SHA and :latest (context ./webfrontend)

- deploy (main branch only)
  - deploy_production (image: docker:27)
    - Executes on the VPS using the host Docker socket. Steps:
      1) Log in to the container registry with CI credentials.
      2) Ensure /opt/vaps contains the up-to-date repo (safe-directory, fetch main, hard reset).
      3) Verify TLS files at /opt/vaps/ssl (certificate.crt, private.key) and set secure permissions.
      4) docker compose down -v (stop stack and remove volumes).
      5) docker compose pull (fetch fresh images).
      6) docker compose up -d (start full stack).
      7) docker image prune -f (cleanup dangling images).

- Mobile APK job
  - build_deploy_apk (stage: deploy; image: ghcr.io/cirruslabs/flutter:stable)
    - Builds Flutter release APK from mobilefrontend.
    - Copies app-release.apk to out/vaps.apk, uploads to VPS:/opt/vaps/apk/vaps.apk (SSH key or sshpass).
    - Triggers docker compose -f docker-compose.yml up -d apk-server to serve the updated APK.
    - Rules: runs on tags, on main when mobilefrontend/**/* changes, or manual.

Required CI/CD variables:

- Deployment: VPS_IP, VPS_USER, VPS_PASS (or DEPLOY_SSH_PRIVATE_KEY)
- Registry (auto): CI_REGISTRY, CI_REGISTRY_USER, CI_REGISTRY_PASSWORD, CI_REGISTRY_IMAGE

---

## Runtime Stack (docker-compose.yml)

Core services:

- postgres — image: postgres:15
  - Primary database. Volume: pgdata. Healthcheck with pg_isready.
- postgrest — image: postgrest/postgrest
  - REST API over PostgreSQL using PGRST_DB_URI at port 3000.
- backend — image: ${CI_REGISTRY_IMAGE}/backend:latest
  - Spring Boot app on port 8080. Connects to Postgres using SPRING_DATASOURCE_URL.
- frontend — image: ${CI_REGISTRY_IMAGE}/frontend:latest
  - Next.js app on port 3000. Healthcheck via curl -f http://localhost:3000.
- traefik — image: traefik:v3.0
  - Reverse proxy + TLS termination. HTTP:80, HTTPS:443. Redirects HTTP→HTTPS.
- apk-server — image: nginx:alpine
  - Serves ./apk at port 80. Redirects / to /vaps.apk for direct download.

Monitoring and logging:

- postgres-exporter — image: quay.io/prometheuscommunity/postgres-exporter:latest
  - Exposes DB metrics at :9187 using DATA_SOURCE_NAME.
- cadvisor — image: gcr.io/cadvisor/cadvisor:latest
  - Exposes container metrics at :8080.
- node-exporter — image: prom/node-exporter:latest
  - Exposes host metrics at :9100.
- loki — image: grafana/loki:2.9.6
  - Log aggregation backend. Volume: loki-data. Config: monitoring/loki/config.yml.
- promtail — image: grafana/promtail:2.9.6
  - Ships logs from host and containers to Loki. Config: monitoring/promtail/config.yml.
- prometheus — image: prom/prometheus:latest
  - Scrapes exporters per monitoring/prometheus.yml. Internally :9090; routed via Traefik.
- grafana — image: grafana/grafana:latest
  - Dashboards for metrics and logs. Admin creds via GF_SECURITY_ADMIN_USER / GF_SECURITY_ADMIN_PASSWORD. Routed via Traefik.

Volumes: pgdata, grafana-data, prometheus-data, loki-data

---

## Traefik Routing and TLS

Entrypoints:

- web (:80) and websecure (:443)
- All HTTP is redirected to HTTPS

Configuration:

- Static file: traefik/traefik.yml
- Dynamic files: traefik/dynamic/
- TLS certs: mounted at /ssl (from /opt/vaps/ssl on the server)
  - /ssl/certificate.crt
  - /ssl/private.key

Routers (via labels on services):

- backend → Host(`backend.vaps.uk`) → service port 8080
- frontend → Host(`frontend.vaps.uk`) → service port 3000
- prometheus → Host(`prometheus.vaps.uk`) → service port 9090 → middleware dashboard-auth@file
- grafana → Host(`grafana.vaps.uk`) → service port 3000 → middleware dashboard-auth@file
- traefik-dashboard → Host(`traefik.vaps.uk`) → service api@internal → middleware dashboard-auth@file
- apk-server → Host(`apk.vaps.uk`, `android.vaps.uk`) → service port 80 → middleware apk-redirect@docker (regex ^/$ → /vaps.apk)

---

## Metrics and Logging

Metrics (Prometheus):

- node-exporter (:9100) — host metrics (CPU, memory, filesystem, network)
- cadvisor (:8080) — container metrics
- postgres-exporter (:9187) — database metrics

Dashboards (Grafana):

- Grafana reads from Prometheus (metrics) and Loki (logs)
- Admin credentials: GF_SECURITY_ADMIN_USER, GF_SECURITY_ADMIN_PASSWORD
- Provisioning/dashboards: monitoring/grafana/

Logging (Loki + Promtail):

- Promtail tails /var/log and Docker container logs; forwards to Loki
- Loki stores logs in loki-data with config at monitoring/loki/config.yml

---

## APK Delivery

CI job: build_deploy_apk

- Build: Flutter release APK using ghcr.io/cirruslabs/flutter:stable
- Artifact: out/vaps.apk
- Deploy: Upload to VPS:/opt/vaps/apk/vaps.apk (SSH key or sshpass)
- Serve: docker compose up -d apk-server (nginx:alpine) with redirect / → /vaps.apk

---

## Operations

Prerequisites on VPS:

- DNS A/AAAA records for: backend.vaps.uk, frontend.vaps.uk, prometheus.vaps.uk, grafana.vaps.uk, traefik.vaps.uk, apk.vaps.uk, android.vaps.uk
- TLS files under /opt/vaps/ssl: certificate.crt and private.key
- Optional: Basic auth users in traefik/htpasswd

Common commands (on server):

```bash
# Update stack
docker compose pull && docker compose up -d

# Tail logs
docker compose logs -f traefik backend frontend
```

Troubleshooting:

- Routing/TLS issues → check Traefik logs and traefik/dynamic/ configs
- Grafana/Prometheus 401/403 → verify dashboard-auth@file and htpasswd
- Backend DB connectivity → ensure postgres is healthy and SPRING_DATASOURCE_URL points to postgres:5432
