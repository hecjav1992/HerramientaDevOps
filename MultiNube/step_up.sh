
#!/bin/bash

set -e

echo "Configurando servidor Nginx..."

sudo cp /tmp/index.html /var/www/html/index.html

sudo chmod 644 /var/www/html/index.html

sudo systemctl enable nginx

sudo systemctl restart nginx

echo "Verificando el servicio..."

sudo systemctl is-active nginx

curl --fail http://localhost

echo "Limpiando archivos temporales..."

sudo rm /tmp/index.html

sudo apt-get clean

echo "Configuracion finalizada correctamente"
