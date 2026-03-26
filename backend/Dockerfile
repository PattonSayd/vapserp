# ---- Build stage ----
FROM gradle:8.7.0-jdk21-alpine AS builder
WORKDIR /workspace

# Copy gradle files first for better caching
COPY build.gradle.kts settings.gradle.kts gradle/ ./
RUN gradle dependencies --no-daemon

# Copy source code
COPY src ./src

# Download dependencies and build JAR (skip tests – they already ran in CI)
RUN gradle clean bootJar -x test --no-daemon

# ---- Runtime stage ----
FROM eclipse-temurin:21-jre-alpine

# Install curl for health checks
RUN apk add --no-cache curl

WORKDIR /app

RUN addgroup -g 1001 -S appgroup && adduser -u 1001 -S appuser -G appgroup

COPY --from=builder /workspace/build/libs/*.jar app.jar

# Change ownership to non-root user
RUN chown -R appuser:appgroup /app

USER appuser
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
