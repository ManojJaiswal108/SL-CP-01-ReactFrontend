FROM node:18

ENV HOME=/home/app
ENV HOST=0.0.0.0

WORKDIR $HOME/node_docker

COPY package*.json ./

RUN npm install --legacy-peer-deps --progress=false 

COPY . .

EXPOSE 3000

CMD ["npm", "start"]


