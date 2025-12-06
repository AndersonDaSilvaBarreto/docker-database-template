#!/bin/sh

echo "Aguardando o banco de dados em db:5432

while ! nc -z db 5000 do
    sleep
done

echo "Banco de dados ON! Executando migrations"
npx prisma migrate deploy

echo "Inicializando a aplicação"
npm start