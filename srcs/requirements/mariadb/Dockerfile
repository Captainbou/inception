FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server && \
    rm -rf /var/lib/apt/lists/*
   
COPY conf/mariadb.cnf /etc/mysql/mariadb.conf.d/mariadb.cnf
    
COPY tools/init.sh /usr/local/bin/init_mariadb.sh
RUN chmod +x /usr/local/bin/init_mariadb.sh

ENTRYPOINT ["init_mariadb.sh"]
