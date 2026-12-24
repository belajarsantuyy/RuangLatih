FROM node:24-bookworm-slim
WORKDIR /opt/ruanglatih
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts && mkdir -p /data && chown node:node /data
COPY public/ ./public/
COPY server/ ./server/
COPY src/answers.ts ./src/
COPY soal/ ./soal/
USER node
ENV NODE_ENV=production BIND_ADDRESS=0.0.0.0 DATA_DIR=/data PORT=3000
EXPOSE 3000
CMD ["node","server/start.mjs"]
