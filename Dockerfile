FROM node

ENV MONGO_DB_USERNAME=root \
	MONGO_DB_PASSWORD=root

WORKDIR /testapp

COPY package*.json ./

RUN npm install

COPY . .

CMD ["npm","run","dev"]