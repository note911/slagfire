FROM node:22-alpine
WORKDIR /app
COPY slagfire-server.zip .
RUN unzip -q slagfire-server.zip
WORKDIR /app/slagfire-server
RUN npm install --omit=dev
CMD ["node", "server.js"]
