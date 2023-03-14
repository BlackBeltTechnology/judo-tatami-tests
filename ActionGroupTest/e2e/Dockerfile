FROM cypress/included:12.7.0

WORKDIR /app

COPY package.json .
COPY package-lock.json .

ENV CI=1
RUN npm ci

RUN npm run cypress:verify
