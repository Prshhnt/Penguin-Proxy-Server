FROM node:18-alpine

LABEL maintainer="Prshhnt"
LABEL description="Penguin Proxy Server - Self-hosted tunneling server"

WORKDIR /app

COPY package*.json ./

RUN npm ci --production && npm cache clean --force

COPY . .

ENV NODE_ENV=production
EXPOSE 3000

ENTRYPOINT ["node", "-r", "esm", "./bin/server"]
