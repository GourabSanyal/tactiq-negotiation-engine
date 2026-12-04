FROM node:24-bookworm-slim

WORKDIR /app

COPY . .

RUN corepack enable && yarn install

EXPOSE 4000

CMD ["sh", "-c", "yarn workspace @nie/shared build && yarn workspace @nie/api build && yarn workspace @nie/api start"]
