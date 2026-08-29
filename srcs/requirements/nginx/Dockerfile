FROM debian:oldstable
RUN apt-get update && apt-get install -y procps curl nginx
RUN mkdir -p /etc/nginx/ssl/
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/ssl/nginx.key -out /etc/nginx/ssl/nginx.crt -subj "/C=MO/L=Khouribga/O=42/OU=1337/CN=zbouchra.42.fr"
RUN rm -f /etc/nginx/nginx.conf
COPY conf/mynginx.conf /etc/nginx/nginx.conf
ENTRYPOINT [ "nginx" , "-g" , "daemon off;"]