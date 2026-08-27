FROM nginxinc/nginx-unprivileged:alpine

USER root

EXPOSE 8080

USER 1000