# Fase 1: prepara os ficheiros do site com as permissões certas
FROM alpine:3.21 AS build
WORKDIR /src
COPY site/ ./site/
RUN find site -type d -exec chmod 755 {} + && find site -type f -exec chmod 644 {} +

# Fase 2: imagem final, sem root (utilizador nginx, porta 8080)
FROM nginxinc/nginx-unprivileged:alpine
COPY --from=build /src/site/ /usr/share/nginx/html/
EXPOSE 8080
