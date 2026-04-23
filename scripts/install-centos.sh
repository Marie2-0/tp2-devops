#!/bin/bash
echo "=== Installation de l'environnement DevOps sur CentOS ==="

echo "--- Mise à jour du système ---"
sudo dnf update -y

echo "--- Installation des outils de base ---"
sudo dnf install -y curl wget git nano

echo "--- Installation de Docker ---"
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io
sudo systemctl enable --now docker
sudo usermod -aG docker $USER

echo "--- Désactivation de cockpit.socket (libère le port 9090) ---"
sudo systemctl stop cockpit.socket
sudo systemctl disable cockpit.socket

echo "--- Ouverture des ports dans le pare-feu ---"
sudo firewall-cmd --permanent --add-port=5000/tcp
sudo firewall-cmd --permanent --add-port=9090/tcp
sudo firewall-cmd --permanent --add-port=3000/tcp
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --reload

echo "--- Installation de Docker Compose ---"
sudo dnf install -y docker-compose-plugin

echo "--- Vérification ---"
docker --version
docker compose version

echo "=== Installation terminée ! Déconnectez-vous et reconnectez-vous pour appliquer le groupe docker ==="
