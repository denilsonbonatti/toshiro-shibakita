#!/bin/bash

# Verificando se o nfs-server já está instalado
if dpkg -l | grep -q nfs-kernel-server; then
    echo "nfs-kernel-server já está instalado."
else
    echo "Instalando nfs-kernel-server..."
    sudo apt update
    sudo apt install -y nfs-kernel-server
fi

# Criação dos diretórios necessários
echo "Criando diretórios para compartilhamento NFS..."
sudo mkdir -p /var/lib/docker/volumes/app/_data
sudo mkdir -p /var/lib/docker/volumes/data/_data

# Definindo as permissões de acesso
echo "Configurando permissões nos diretórios..."
sudo chown nobody:nogroup /var/lib/docker/volumes/app/_data
sudo chmod 777 /var/lib/docker/volumes/app/_data

sudo chown nobody:nogroup /var/lib/docker/volumes/data/_data
sudo chmod 777 /var/lib/docker/volumes/data/_data

# Configuração do NFS
echo "Configurando o arquivo /etc/exports para compartilhamento..."
echo "/var/lib/docker/volumes/app/_data    *(rw,sync,no_subtree_check)" | sudo tee -a /etc/exports
echo "/var/lib/docker/volumes/data/_data   *(rw,sync,no_subtree_check)" | sudo tee -a /etc/exports

# Reiniciando o serviço NFS para aplicar as alterações
echo " Reiniciando o serviço NFS... "
sudo exportfs -a
sudo systemctl restart nfs-kernel-server

echo " NFS-Server configurado com sucesso!! "
