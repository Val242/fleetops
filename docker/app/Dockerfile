# Build stage
FROM node:22-alpine AS builder

WORKDIR /app

# Install dependencies
COPY fleetops-api/package*.json ./
RUN npm ci

# Copy application source
COPY fleetops-api/ ./

# Generate Prisma client
RUN npx prisma generate

# Build NestJS application
RUN npm run build

# Production stage
FROM node:22-alpine AS production

WORKDIR /app

ENV NODE_ENV=production

# Install production dependencies
COPY fleetops-api/package*.json ./
RUN npm ci --omit=dev

# Copy Prisma schema and generated client
COPY --from=builder /app/node_modules/.prisma ./node_modules/.prisma
COPY --from=builder /app/node_modules/@prisma ./node_modules/@prisma
COPY --from=builder /app/prisma ./prisma

# Copy compiled application
COPY --from=builder /app/dist ./dist

EXPOSE 3000

CMD ["node", "dist/main"]
