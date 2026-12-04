FROM node:24-bookworm-slim

WORKDIR /app

COPY . .

RUN corepack enable && yarn install

EXPOSE 3000

CMD ["yarn", "workspace", "@nie/web", "dev", "--hostname", "0.0.0.0", "--port", "3000"]
