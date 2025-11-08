# Build stage
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --legacy-peer-deps || npm install --legacy-peer-deps
COPY . .
RUN npm run build

# Runtime stage
FROM nginx:1.25-alpine
COPY --from=build /app/build /usr/share/nginx/html
# Default nginx image listens on 80
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
