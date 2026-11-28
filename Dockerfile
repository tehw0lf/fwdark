FROM nginx:alpine-slim
RUN apk upgrade --no-cache
# the base image's welcome and error pages
RUN rm /usr/share/nginx/html/*.html
COPY nginx.conf /etc/nginx/nginx.conf
COPY security-headers.conf /etc/nginx/security-headers.conf
COPY style.css /usr/share/nginx/html/style.css
# COPY keeps the build machine's file mode; nginx must be able to read it
RUN chmod a+r /usr/share/nginx/html/style.css
