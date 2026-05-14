#!/bin/bash

# Comprobar si se ejecuta como root
if [ "$EUID" -ne 0 ]; then 
  echo "Por favor, ejecuta el script con sudo."
  exit 1
fi

# Comprobar si se pasaron los argumentos necesarios
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Uso: sudo ./nuevo_dominio.sh <dominio> <puerto_interno>"
  echo "Ejemplo: sudo ./nuevo_dominio.sh test.darioerades.es 8080"
  exit 1
fi

DOMINIO=$1
PUERTO=$2
EMAIL="dario@erades.es"
CONFIG_PATH="/etc/nginx/sites-available/$DOMINIO"

echo "--- Configurando Nginx para $DOMINIO -> Puerto $PUERTO ---"

# 1. Crear la configuración de Nginx (HTTP temporal para Certbot)
cat <<EOF > "$CONFIG_PATH"
server {
    listen 80;
    server_name $DOMINIO;

    location / {
        proxy_pass http://localhost:$PUERTO;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

# 2. Habilitar el sitio si no lo está
if [ ! -f "/etc/nginx/sites-enabled/$DOMINIO" ]; then
    ln -s "$CONFIG_PATH" "/etc/nginx/sites-enabled/"
fi

# 3. Probar Nginx y recargar
nginx -t
if [ $? -eq 0 ]; then
    systemctl reload nginx
else
    echo "Error en la configuración de Nginx. Revisa el archivo."
    exit 1
fi

# 4. Ejecutar Certbot
echo "--- Solicitando certificado SSL para $DOMINIO ---"
certbot --nginx -d "$DOMINIO" --non-interactive --agree-tos -m "$EMAIL" --redirect

echo "--- ¡Hecho! El dominio $DOMINIO ya debería estar funcionando en HTTPS ---"
