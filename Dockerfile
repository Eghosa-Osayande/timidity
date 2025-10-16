FROM node:20-alpine
WORKDIR /app

COPY package*.json ./
RUN npm install
RUN npm install -g browserify

COPY . .

RUN npx browserify index.js -o dist/timidity.js -t brfs -s Timidity

CMD ["node", "-e", "console.log('Build complete')"]
