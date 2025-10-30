DATA_DIR=/home/yzhan/data
MARIADB_DIR=$(DATA_DIR)/mariadb
WP_DIR=$(DATA_DIR)/wordpress

DOCKER_COMP=docker-compose -f srcs/docker-compose.yml

all: up

#build image and start container
up:
	mkdir -p $(MARIADB_DIR)
	mkdir -p $(WP_DIR)
	$(DOCKER_COMP) up -d --build

#stop and delete container, net, ect.
down:
	$(DOCKER_COMP) down

#stop container, but not delete
stop:
	$(DOCKER_COMP) stop

#start the stoped container, not rebuild image
start:
	$(DOCKER_COMP) start

clean: down
	docker system prune -af
	doas rm -rf $(MARIADB_DIR)*
	doas rm -rf $(WP_DIR)*

re: clean all

.PHONY: all up down stop start clean re