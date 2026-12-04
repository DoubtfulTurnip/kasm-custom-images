FROM node:26-alpine@sha256:0b8e30cad39525bc7475b098af04fae90f37a981945a51bc129288087ec9129f

WORKDIR /usr/src/app

COPY package*.json ./
RUN apk add --no-cache firefox-esr && \
    npm ci --omit=dev --loglevel=error

COPY . .

ENV PORT=9005
EXPOSE 9005
ENTRYPOINT ["npm", "start", "--", "--docker"]
