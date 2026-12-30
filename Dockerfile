FROM node:26-slim AS builder

RUN mkdir -p /build
WORKDIR /build
COPY package*.json .
COPY src src
COPY templates templates
RUN npm ci && npm run build

FROM nginx:1.30.9-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /build/dist /usr/share/nginx/html/
