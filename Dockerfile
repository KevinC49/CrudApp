FROM node:18-bullseye-slim

WORKDIR /app

COPY package*.json ./

RUN npm install --include=dev --no-audit --no-fund

COPY . .

RUN mkdir -p public

EXPOSE 4000

CMD ["node", "server.js"]
