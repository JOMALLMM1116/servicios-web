FROM nginx:alpine

RUN apk add --no-cache gettext

COPY app/ /usr/share/nginx/html

COPY nginx.conf /etc/nginx/templates/nginx.conf.template

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

