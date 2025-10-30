FROM debian:bullseye

#install mariadb and clean apt cache
RUN apt-get update && \
    apt-get install -y mariadb-server && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

#create mariadb and set premit to user
RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld

#set maariaDB
RUN sed -i "s|^bind-address.*|bind-address = 0.0.0.0|" /etc/mysql/mariadb.conf.d/50-server.cnf && \
    sed -i "s|^#port.*|port = 3306|" /etc/mysql/mariadb.conf.d/50-server.cnf

#copy the start script and add into image
COPY tools/start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

EXPOSE 3306

#run start.sh when docker start
ENTRYPOINT ["start.sh"]

CMD ["mysqld"]