FROM node:24-alpine

WORKDIR /app

COPY package*.json ./
# --ignore-scripts: better-sqlite3 har ferdigbygde filer, men npm ci prøver likevel å kompilere den
RUN npm ci --omit=dev --ignore-scripts

COPY . .

RUN mkdir -p /app/data

# Sikkerhetsoppdateringer fra Alpine. npm brukes ikke i drift og fjernes for å slippe sårbarhetene som følger med.
RUN apk upgrade --no-cache \
  && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
EXPOSE 3016

CMD ["node", "server.js"]
