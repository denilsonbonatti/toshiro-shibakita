#!/bin/bash

# Verificando se o nfs-common já está instalado
if dpkg -l | grep -q nfs-common; then
    echo "nfs-common já está instalado."
else
    echo "Instalando nfs-common..."
    sudo apt update
    sudo apt install -y nfs-common
fi

# Criando diretórios necessários para montagem
echo "Criando diretórios para montagem NFS..."
sudo mkdir -p /var/lib/docker/volumes/app/_data
sudo mkdir -p /var/lib/docker/volumes/data/_data

# Definindo permissões
echo "Configurando permissões nos diretórios..."
sudo chown nobody:nogroup /var/lib/docker/volumes/app/_data
sudo chmod 777 /var/lib/docker/volumes/app/_data

sudo chown nobody:nogroup /var/lib/docker/volumes/data/_data
sudo chmod 777 /var/lib/docker/volumes/data/_data

# Adicionando as entradas no /etc/fstab para montagem automática
echo "Adicionando configurações de montagem no /etc/fstab..."
echo "/var/lib/docker/volumes/app/_data /var/lib/docker/volumes/app/_data nfs defaults 0 0" | sudo tee -a /etc/fstab
echo "/var/lib/docker/volumes/data/_data /var/lib/docker/volumes/data/_data nfs defaults 0 0" | sudo tee -a /etc/fstab

# Montando os diretórios NFS
echo "Montando os diretórios NFS..."
sudo mount -a

echo "NFS-Common instalado e configurado com sucesso!! "
