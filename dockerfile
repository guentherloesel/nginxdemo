FROM nginxinc/nginx-unprivileged:alpine

USER root

# Copy the demo page into nginx default web root.
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html
COPY --chown=nginx:nginx robots.txt /usr/share/nginx/html/robots.txt

EXPOSE 8080

USER 1000