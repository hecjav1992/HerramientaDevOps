
#!/bin/bas
set -e

echo "Actualizando repositorios..."
sudo apt-get update

echo "Instalando Apache..."
sudo apt-get install -y apache2

echo "Configurando servicio..."
sudo systemctl enable apache2
sudo systemctl start apache2

echo "Creando pagina web..."

echo "<h1>Servidor creado con Packer</h1>" | \
sudo tee /var/www/html/index.html

echo "Instalacion completada"
