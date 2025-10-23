FROM debian:latest

# Créer le dossier /root s'il n'existe pas
RUN mkdir -p /root

# Créer le fichier de configuration env dans /root
RUN echo "KEY=12345" > /root/env

# Afficher le contenu du fichier pour vérification
RUN cat /root/env

# Commande par défaut
CMD ["/bin/bash"]
