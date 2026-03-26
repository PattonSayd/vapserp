# VapsERP

Enterprise Resource Planning system - Full stack application including Backend (Spring Boot), Frontend (Next.js) and mobile application (Flutter).

## Documentation

For the complete guide (CI/CD pipeline, docker-compose runtime stack, Traefik routing & TLS, metrics/logging, and APK delivery), see:

- [docs/platform.md](docs/platform.md)

## Architecture




- **Backend**: Spring Boot 3.x + PostgreSQL
- **Frontend**: Next.js + TypeScript
- **Mobile**: Flutter
- **Reverse Proxy**: Nginx
- **Container Registry**: GitLab Container Registry
- **CI/CD**: GitLab CI/CD

## Development Environment

### Local Development

Use `docker-compose-dev.yml` file for local development:

```bash
# Start all services with local build
docker-compose -f docker-compose-dev.yml up -d

# Start only database services (to run backend/frontend in IDE)
docker-compose -f docker-compose-dev.yml up -d postgres postgrest
```

### Production Deployment

In production environment, images are pulled from container registry:

```bash
# Start production services (pulls images from registry)
docker-compose up -d
```

## CI/CD Pipeline

The project is fully automated with **GitLab CI/CD**.

### Pipeline Stages

| Stage | Jobs | Branches |
|-------|------|----------|
| **test** | `test_backend`, `test_webfrontend` | All branches |
| **integration** | `integration_test_backend` | All branches |
| **build** | `build_images` | `main` only |
| **deploy** | `deploy_production` | `main` only |

Behaviour:

* A feature branch push runs **tests** and **integration** only.  
  Useful for fast feedback during development.
* When changes reach the `main` branch (direct push or merge-request), the full
  pipeline executes: test → integration → build → deploy.
* Visual dependencies are expressed with `needs:` so the pipeline graph shows
  arrows: `build_images → deploy_production`.

### Quick-Deploy Pipeline

For hot-fixes or configuration-only changes you can run just the deploy stage
without rebuilding images:

```bash
git push origin HEAD -o ci.variable="CI_CONFIG_PATH=.gitlab-deploy.yml"
```

GitLab will load `.gitlab-deploy.yml`, which contains only the
`deploy_production` job.

---

## Container Registry & Deployment

Images are stored in the private registry **registry.vaps.uk**.  The compose
file falls back to this registry automatically if CI variables are not
present.

### Required CI/CD Variables

| Variable | Description |
|----------|-------------|
| `VPS_IP` | Production server IP |
| `VPS_USER` | SSH user on the server |
| `VPS_PASS` | SSH password |
| *(auto)* `CI_REGISTRY` | Registry URL (`registry.vaps.uk`) |
| *(auto)* `CI_REGISTRY_USER` | Registry user (project token) |
| *(auto)* `CI_REGISTRY_PASSWORD` | Registry password |
| *(auto)* `CI_REGISTRY_IMAGE` | Base image path `registry.vaps.uk/root/vapserp` |

### Manual Operations

```bash
# Login (if you really need to push manually)
docker login registry.vaps.uk

# Build and push
docker build -t registry.vaps.uk/root/vapserp/backend:latest ./backend
docker push registry.vaps.uk/root/vapserp/backend:latest

docker build -t registry.vaps.uk/root/vapserp/frontend:latest ./webfrontend
docker push registry.vaps.uk/root/vapserp/frontend:latest

docker build -t registry.vaps.uk/root/vapserp/nginx:latest -f ./nginx/Dockerfile .
docker push registry.vaps.uk/root/vapserp/nginx:latest
```

---

The project uses GitLab Container Registry. CI/CD pipeline automatically:

1. Runs tests
2. Builds Docker images
3. Pushes to GitLab Container Registry
4. Deploys to production server with **zero-downtime rolling updates**

### Zero-Downtime Deployment

The deployment strategy minimizes downtime using:

- **Rolling Updates**: Services are updated one by one, not all at once
- **Health Checks**: Each service must be healthy before updating the next
- **Service Dependencies**: Nginx waits for backend/frontend to be healthy
- **Graceful Updates**: `--no-deps` flag prevents unnecessary restarts

**Update Order:**
1. Backend (with health check wait)
2. Frontend 
3. Nginx (reverse proxy)

This ensures your application stays available during deployments!

### Required CI/CD Variables

The following variables need to be configured in GitLab CI/CD settings:

**Deployment Variables:**
- `VPS_IP`: Production server IP address
- `VPS_USER`: SSH username for production server
- `VPS_PASS`: SSH password for production server

**Container Registry Variables (Auto-configured by GitLab):**
- `CI_REGISTRY`: GitLab Container Registry URL
- `CI_REGISTRY_USER`: Registry username
- `CI_REGISTRY_PASSWORD`: Registry password
- `CI_REGISTRY_IMAGE`: Base image path in registry

### Manual Container Operations

```bash
# Login to registry
docker login registry.gitlab.com

# Build and push images
docker build -t registry.gitlab.com/root/vapserp/backend:latest ./backend
docker push registry.gitlab.com/root/vapserp/backend:latest

docker build -t registry.gitlab.com/root/vapserp/frontend:latest ./webfrontend
docker push registry.gitlab.com/root/vapserp/frontend:latest

docker build -t registry.gitlab.com/root/vapserp/nginx:latest -f ./nginx/Dockerfile .
docker push registry.gitlab.com/root/vapserp/nginx:latest
```



***

# Editing this README

When you're ready to make this README your own, just edit this file and use the handy template below (or feel free to structure it however you want - this is just a starting point!). Thanks to [makeareadme.com](https://www.makeareadme.com/) for this template.

## Suggestions for a good README

Every project is different, so consider which of these sections apply to yours. The sections used in the template are suggestions for most open source projects. Also keep in mind that while a README can be too long and detailed, too long is better than too short. If you think your README is too long, consider utilizing another form of documentation rather than cutting out information.

## Name
Choose a self-explaining name for your project.

## Description
Let people know what your project can do specifically. Provide context and add a link to any reference visitors might be unfamiliar with. A list of Features or a Background subsection can also be added here. If there are alternatives to your project, this is a good place to list differentiating factors.

## Badges
On some READMEs, you may see small images that convey metadata, such as whether or not all the tests are passing for the project. You can use Shields to add some to your README. Many services also have instructions for adding a badge.

## Visuals
Depending on what you are making, it can be a good idea to include screenshots or even a video (you'll frequently see GIFs rather than actual videos). Tools like ttygif can help, but check out Asciinema for a more sophisticated method.

## Installation
Within a particular ecosystem, there may be a common way of installing things, such as using Yarn, NuGet, or Homebrew. However, consider the possibility that whoever is reading your README is a novice and would like more guidance. Listing specific steps helps remove ambiguity and gets people to using your project as quickly as possible. If it only runs in a specific context like a particular programming language version or operating system or has dependencies that have to be installed manually, also add a Requirements subsection.

## Usage
Use examples liberally, and show the expected output if you can. It's helpful to have inline the smallest example of usage that you can demonstrate, while providing links to more sophisticated examples if they are too long to reasonably include in the README.

## Support
Tell people where they can go to for help. It can be any combination of an issue tracker, a chat room, an email address, etc.

## Roadmap
If you have ideas for releases in the future, it is a good idea to list them in the README.

## Contributing
State if you are open to contributions and what your requirements are for accepting them.

For people who want to make changes to your project, it's helpful to have some documentation on how to get started. Perhaps there is a script that they should run or some environment variables that they need to set. Make these steps explicit. These instructions could also be useful to your future self.

You can also document commands to lint the code or run tests. These steps help to ensure high code quality and reduce the likelihood that the changes inadvertently break something. Having instructions for running tests is especially helpful if it requires external setup, such as starting a Selenium server for testing in a browser.

## Authors and acknowledgment
Show your appreciation to those who have contributed to the project.

## License
For open source projects, say how it is licensed.

## Project status
If you have run out of energy or time for your project, put a note at the top of the README saying that development has slowed down or stopped completely. Someone may choose to fork your project or volunteer to step in as a maintainer or owner, allowing your project to keep going. You can also make an explicit request for maintainers.
