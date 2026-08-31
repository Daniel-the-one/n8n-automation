# Image n8n officielle + ffmpeg pour l'assemblage vidéo local
FROM docker.io/n8nio/n8n:latest

USER root

# ffmpeg est requis par le workflow TikTok pour assembler image + audio en vidéo (montage vidéo)
RUN apk add --no-cache ffmpeg

# Retour à l'utilisateur non-root standard de l'image n8n (sécurité)
USER node

# Le port et le point d'entrée sont déjà définis par l'image de base n8nio/n8n
