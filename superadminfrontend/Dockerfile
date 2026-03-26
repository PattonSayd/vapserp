# ---- Build stage ----
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci && npm cache clean --force
COPY . .
RUN npm run build

# ---- Runtime stage ----
FROM node:20-alpine

# Install curl for health checks
RUN apk add --no-cache curl

ENV NODE_ENV=production
WORKDIR /app
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/public ./public
COPY --from=builder /app/next.config.ts ./
COPY --from=builder /app/i18n.ts ./
COPY --from=builder /app/languages ./languages
ENV PORT=3000
EXPOSE 3000
CMD ["npm","start"]
