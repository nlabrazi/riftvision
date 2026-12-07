# syntax=docker/dockerfile:1
ARG NODE_IMAGE=node:26-bookworm-slim

FROM ${NODE_IMAGE} AS base
WORKDIR /app

# Dependencies
COPY package*.json ./

# Temporary GitHub Packages authentication
RUN --mount=type=secret,id=npmrc,target=/root/.npmrc,required=true npm ci

# Application
COPY . .

FROM base AS dev
ENV NODE_ENV=development
RUN mkdir -p /app/.nuxt /app/node_modules/.cache /app/node_modules/.vite \
    && chown node:node /app /app/.nuxt /app/node_modules /app/node_modules/.cache /app/node_modules/.vite
USER node
EXPOSE 3000
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "3000"]

FROM base AS build
ENV NODE_ENV=production
RUN npm run build

FROM ${NODE_IMAGE} AS prod
WORKDIR /app
ENV NODE_ENV=production
RUN chown node:node /app
COPY --from=build --chown=node:node /app/.output ./.output
COPY --from=build --chown=node:node /app/node_modules ./node_modules
COPY --from=build --chown=node:node /app/package.json ./package.json
COPY --from=build --chown=node:node /app/scripts/daily-scan.ts ./scripts/daily-scan.ts
COPY --from=build --chown=node:node /app/server ./server
COPY --from=build --chown=node:node /app/shared ./shared
USER node
EXPOSE 3000
CMD ["node", ".output/server/index.mjs"]
