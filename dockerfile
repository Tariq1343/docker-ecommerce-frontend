# Base image (Node.js 20)
FROM node:20

# Container ke andar ek working folder banao
WORKDIR /app

# package.json aur package-lock.json ko copy karo container mein
COPY package*.json ./

# dependencies install karo
RUN npm install

# Baaki sab project files copy karo
COPY . .

# Dev server ka port expose karo
EXPOSE 5173

# App start karne ka command do
CMD ["npm", "run", "dev", "--", "--host"]
