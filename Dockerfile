# 🚨 ISCO 1: Usar a tag 'latest' em vez de uma versão específica quebra a reprodutibilidade.
FROM node:latest

WORKDIR /app

# 🚨 ISCO 2: Copiar tudo às cegas (pode copiar ficheiros .env e pastas node_modules locais)
COPY . .

RUN npm install

# 🚨 ISCO 3: Passar credenciais de AWS diretamente no Dockerfile (ficarão no histórico da imagem)
ENV AWS_ACCESS_KEY_ID="AKIAIOSFODNN7EXAMPLE"
ENV AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"

# 🚨 ISCO 4: Correr a aplicação como utilizador 'root' (Péssima prática de segurança em containers)
EXPOSE 8080
CMD ["npm", "start"]