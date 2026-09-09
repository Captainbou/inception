COMPOSE_FILE = srcs/docker-compose.yml
DATA_DIR = /home/zbouchra/data

all: 
	mkdir -p $(DATA_DIR)/wordpress
	mkdir -p $(DATA_DIR)/mariadb
	docker compose -f $(COMPOSE_FILE) up -d --build

up:
	docker compose -f $(COMPOSE_FILE) up -d

down:
	docker compose -f $(COMPOSE_FILE) down

clean: down
	docker compose -f $(COMPOSE_FILE) down -v

fclean: clean
	docker compose -f $(COMPOSE_FILE) down --rmi all
	sudo rm -rf $(DATA_DIR)/wordpress
	sudo rm -rf $(DATA_DIR)/mariadb

re: fclean all

prune:
	docker system prune -a -f
rmi:
	docker rmi -f $$(docker images -a -q)
rmc:
	docker rm -f $$(docker ps -a -q)
ps:
	docker ps -a


.PHONY: all down clean fclean re prune rmi rmc ps
