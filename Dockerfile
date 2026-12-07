FROM node:20-alpine

WORKDIR /app

ENV NODE_ENV=production \
    PORT=5000

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY server.js index.html admin.html data.json fashion-hero.jpg fashion-shop-hero.jpg ./

EXPOSE 5000

CMD ["npm", "start"]
