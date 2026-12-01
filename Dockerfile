FROM node:20-alpine
WORKDIR /app

# Copy package.json (and lockfile if it exists)
COPY package*.json ./

# FIX: Use npm install instead of npm ci so it works even if you forgot the lockfile
RUN npm install --omit=dev

COPY . .
ENV NODE_ENV=production
EXPOSE 3000
USER node
CMD ["node", "--enable-source-maps", "server.js"]