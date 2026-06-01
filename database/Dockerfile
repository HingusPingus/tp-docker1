FROM ubuntu:latest

ENV MYSQL_ROOT_PASSWORD=rootpass
ENV MYSQL_DATABASE=app_development
ENV MYSQL_USER=app_user
ENV MYSQL_PASSWORD=app_password
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y mysql-server && \
    rm -rf /var/lib/apt/lists/*

RUN sed -i 's/bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf && \
    usermod -d /var/lib/mysql mysql

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 3306

CMD ["/start.sh"]