COMPOSE_FILE = srcs/docker-compose.yml
DATA_DIR = /Users/zakaria/data

all: 
	mkdir -p $(DATA_DIR)/wordpress
	mkdir -p $(DATA_DIR)/mariadb
	docker compose -f $(COMPOSE_FILE) up -d --build

down:
	docker compose -f $(COMPOSE_FILE) down

clean: down
	docker compose -f $(COMPOSE_FILE) down -v

fclean: clean
	docker system prune -af --volumes
	sudo rm -rf $(DATA_DIR)/wordpress/*
	sudo rm -rf $(DATA_DIR)/mariadb/*

re: fclean all

.PHONY: all down clean fclean re