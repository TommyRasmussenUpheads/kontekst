FROM node:24-alpine

WORKDIR /app

COPY package*.json ./
# --ignore-scripts: better-sqlite3 har ferdigbygde filer, men npm ci prøver likevel å kompilere den
RUN npm ci --omit=dev --ignore-scripts

COPY . .

RUN mkdir -p /app/data

EXPOSE 3016

CMD ["node", "server.js"]
