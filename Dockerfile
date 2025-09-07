FROM node:20-alpine

# Tools
RUN apk add --no-cache git bash

# App
WORKDIR /app
RUN git clone --depth=1 https://github.com/teddy-vltn/vinted-discord-bot.git src
WORKDIR /app/src

# Dependencies
RUN npm ci || npm install

# Copy flexible entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Run
CMD ["/entrypoint.sh"]
