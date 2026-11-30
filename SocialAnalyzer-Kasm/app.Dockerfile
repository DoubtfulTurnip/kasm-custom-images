FROM node:26-alpine@sha256:6bd9ab43c0ec0190ca7b2d193906cb8b7edf6e7f4afa43ddeccd6452710bffb5

WORKDIR /usr/src/app

COPY package*.json ./
RUN apk add --no-cache firefox-esr && \
    npm ci --omit=dev --loglevel=error

COPY . .

ENV PORT=9005
EXPOSE 9005
ENTRYPOINT ["npm", "start", "--", "--docker"]
