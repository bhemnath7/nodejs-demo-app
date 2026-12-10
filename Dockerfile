FROM node:22-alpine

ENV NODE_ENV=production \
    PORT=3000

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY --chown=node:node app.js ./

USER node

EXPOSE 3000

CMD ["node", "app.js"]
