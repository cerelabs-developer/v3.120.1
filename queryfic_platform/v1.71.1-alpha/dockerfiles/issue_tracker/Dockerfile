# Use Node 22 to match your environment
FROM node:22.1.0-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# Serve with Nginx
FROM nginx:stable-alpine
WORKDIR /usr/share/nginx/html
RUN rm -rf ./*

COPY --from=build /app/dist .

# Uncomment the next line if using client-side routing
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 5042
CMD ["nginx", "-g", "daemon off;"]
