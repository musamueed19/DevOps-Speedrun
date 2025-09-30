# Simple Node.js web server for Docker labs
FROM node:20-alpine AS base
WORKDIR /app
COPY package*.json ./
# Use npm install to avoid requiring a lockfile in this learning repo
RUN npm install --omit=dev
COPY . .
EXPOSE 3000
CMD ["node", "server.js"]
