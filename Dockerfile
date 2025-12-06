FROM node:22

WORKDIR /app

#O que for preciso ser feito

COPY . .

# caso a imagem seja linux
RUN apt-get update && apt-get install -y netcat
# caso a imagem seja alpine
RUN apk add --no-cache netcat-openbsd

RUN chmod +x entrypoint.sh
ENTRYPOINT [ "sh", "./entrypoint.sh" ]