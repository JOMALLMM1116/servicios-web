#!/bin/sh

set -eu

NGINX_PORT="${NGINX_PORT:-80}"
SERVER_NAME="${SERVER_NAME:-localhost}"
export NGINX_PORT SERVER_NAME

echo "============================================================"
echo " Sitio Servicios - iniciando contenedor"
echo "============================================================"
echo " Puerto interno : ${NGINX_PORT}"
echo " Server name    : ${SERVER_NAME}"
echo "------------------------------------------------------------"

PLANTILLA="/etc/nginx/templates/nginx.conf.template"
DESTINO="/etc/nginx/conf.d/default.conf"

echo "Generando configuracion desde la plantilla..."
envsubst '${NGINX_PORT} ${SERVER_NAME}' < "$PLANTILLA" > "$DESTINO"
echo "  -> $DESTINO generado"

for archivo in index.html 404.html estilos.css; do
    if [ -f "/usr/share/nginx/html/$archivo" ]; then
        echo "  OK     $archivo"
    else
        echo "  FALTA  $archivo"
        exit 1
    fi
done

echo "------------------------------------------------------------"
echo "Validando la configuracion de Nginx..."
nginx -t

echo "------------------------------------------------------------"
echo "Nginx listo. Sitio disponible en el puerto ${NGINX_PORT}."
echo "============================================================"

exec nginx -g 'daemon off;'