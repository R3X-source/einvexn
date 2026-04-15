FROM node:18-slim

# Instalación de herramientas básicas de compilación
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY package*.json ./
RUN npm install --production
COPY . .

# El puerto que Back4App usará para el monitoreo
EXPOSE 3000

CMD ["npm", "start"]

