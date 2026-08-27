FROM nginxinc/nginx-unprivileged:alpine

USER root

# Copy the demo page into nginx default web root.
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html
COPY --chown=nginx:nginx robots.txt /usr/share/nginx/html/robots.txt
COPY nginx.conf /opt/k8s-demo/default.conf.template
COPY nginx.main.conf /opt/k8s-demo/nginx.main.conf
COPY start-nginx.sh /usr/local/bin/start-nginx
RUN sed -i 's/\r$//' /usr/local/bin/start-nginx \
	&& chmod 0555 /usr/local/bin/start-nginx

EXPOSE 8080

USER nginx

CMD ["/usr/local/bin/start-nginx"]