# Image n8n officielle + ffmpeg pour l'assemblage vidéo local
# L'image n8n récente (v2.x) est "distroless" : apk a été retiré.
# On copie apk depuis une image Alpine via multi-stage pour pouvoir
# installer ffmpeg (requis par le workflow TikTok).

FROM alpine:latest AS apk-source

# Pin : version 2.36.5 = celle qui tournait en prod le 22/08 avant la dérive
# de n8n:latest (le tag flottant a cassé la connexion DB vers Supabase).
FROM docker.io/n8nio/n8n:2.36.5

USER root

# Réinstalle apk (retiré dans l'image distroless récente)
COPY --from=apk-source /sbin/apk /sbin/apk
COPY --from=apk-source /usr/lib/libapk.so* /usr/lib/

# ffmpeg est requis par le workflow TikTok pour assembler image + audio en vidéo.
# Le CDN Alpine renvoie parfois des 502 transitoires : on retente jusqu'à succès.
RUN for i in 1 2 3 4 5 6; do \
      apk add --no-cache ffmpeg && break; \
      echo "apk add ffmpeg a échoué (tentative $i), retry dans 8s..."; \
      sleep 8; \
    done

# Retour à l'utilisateur non-root standard de l'image n8n (sécurité)
USER node

# Le port et le point d'entrée sont déjà définis par l'image de base n8nio/n8n
