# Stage 1 (Build)
FROM node:24-alpine AS build

WORKDIR /app

# Copier les fichiers de dépendances
COPY package*.json ./

# Installer les dépendances
RUN npm install

# Copier tous les fichiers source
COPY . .

# Exécuter la commande de build
RUN npm run build

# Stage 2 (Production)
FROM nginx:alpine

# Copier le dossier dist du stage précédent vers nginx html
COPY --from=build /app/dist /usr/share/nginx/html

# Copier la configuration Nginx
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf

# Exposer le port 80
EXPOSE 80

# Définir la commande
CMD ["nginx", "-g", "daemon off;"]
