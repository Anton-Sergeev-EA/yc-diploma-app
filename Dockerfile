FROM nginx:stable-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce
ARG REVISION=local
LABEL org.opencontainers.image.revision=$REVISION
COPY nginx.conf /etc/nginx/nginx.conf
COPY public/ /usr/share/nginx/html/
RUN printf '%s\n' "$REVISION" > /usr/share/nginx/html/version
USER 101:101
EXPOSE 8080
ENTRYPOINT ["nginx","-g","daemon off;"]
