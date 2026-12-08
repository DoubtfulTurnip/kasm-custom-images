FROM node:26-alpine@sha256:454d0b047f8c94058fee4e5c4c05c6ff84eb61989321c334cbb6f343f295a9eb

WORKDIR /usr/src/app

COPY package*.json ./
RUN apk add --no-cache firefox-esr && \
    npm ci --omit=dev --loglevel=error

COPY . .

ENV PORT=9005
EXPOSE 9005
ENTRYPOINT ["npm", "start", "--", "--docker"]
