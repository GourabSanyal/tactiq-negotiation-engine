FROM node:24-bookworm-slim

WORKDIR /app

COPY . .

RUN corepack enable && yarn install

EXPOSE 4000

CMD ["yarn", "workspace", "@nie/api", "start"]
