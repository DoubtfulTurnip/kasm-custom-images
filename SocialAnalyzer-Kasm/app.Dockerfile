FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

WORKDIR /usr/src/app

COPY package*.json ./
RUN apk add --no-cache firefox-esr && \
    npm ci --omit=dev --loglevel=error

COPY . .

ENV PORT=9005
EXPOSE 9005
ENTRYPOINT ["npm", "start", "--", "--docker"]
