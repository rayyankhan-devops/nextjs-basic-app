# base image
FROM node:22-alpine 
# workdir
WORKDIR /usr/src/app
# dep copy
COPY package*.json .
# dep install
RUN npm i
# souce copy to destination
COPY . .
# build appication (next.js)
RUN npm run build
# expose port
EXPOSE 3000
# start application
CMD ["npm", "run", "dev"]