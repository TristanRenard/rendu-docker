# Utiliser l'image de base node:24-alpine
FROM node:24-alpine

# Définir le répertoire de travail à /app
WORKDIR /app

# Copier les fichiers de dépendances
COPY package*.json ./

# Installer les dépendances
RUN npm install

# Copier le reste des fichiers source
COPY . .

# Exposer le port 3007
EXPOSE 3007

# Définir la commande de démarrage
CMD ["npm", "start"]
