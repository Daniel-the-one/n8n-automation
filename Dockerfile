# Image n8n officielle + ffmpeg pour l'assemblage vidéo local
# L'image n8n récente (v2.x) est "distroless" : apk a été retiré.
# On copie apk depuis une image Alpine via multi-stage pour pouvoir
# installer ffmpeg (requis par le workflow TikTok).

FROM alpine:latest AS apk-source

FROM docker.io/n8nio/n8n:latest

USER root

# Réinstalle apk (retiré dans l'image distroless récente)
COPY --from=apk-source /sbin/apk /sbin/apk
COPY --from=apk-source /usr/lib/libapk.so* /usr/lib/

# ffmpeg est requis par le workflow TikTok pour assembler image + audio en vidéo
RUN apk add --no-cache ffmpeg

# Retour à l'utilisateur non-root standard de l'image n8n (sécurité)
USER node

# Le port et le point d'entrée sont déjà définis par l'image de base n8nio/n8n
