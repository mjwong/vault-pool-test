FROM alpine:3.22
RUN apk add --no-cache curl busybox-extras
# Two busy loops for 60s: shows whether the build CPU cap holds (about 1 core, not 2).
RUN timeout 60 sh -c 'while :; do :; done' & timeout 60 sh -c 'while :; do :; done' & wait
RUN mkdir /www && echo ok > /www/health && echo 'vault pool test build 2' > /www/index.html
# Hangar refuses a root container that has volume mounts.
RUN adduser -D -u 10001 app
USER app
EXPOSE 8080
CMD ["httpd", "-f", "-v", "-p", "8080", "-h", "/www"]
