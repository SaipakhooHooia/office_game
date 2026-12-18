FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY assets /usr/share/nginx/html/assets
# Ensure nginx worker (unprivileged user) can read everything,
# regardless of file permissions in the build context / zip.
RUN chmod -R a+rX /usr/share/nginx/html
EXPOSE 80
