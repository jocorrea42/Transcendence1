
up:
	@if [ ! -d "./postgres/res" ]; then \
		mkdir "./postgres/res"; \
	fi
	docker compose -f docker-compose.yaml up --build

down:
	docker compose -f docker-compose.yaml down

# Solo borra contenedores/volumenes/imagenes locales de ESTE proyecto.
# (Antes borraba todo Docker de la maquina.)
clean:
	docker compose -f docker-compose.yaml down --volumes --rmi local
	@echo "Deleted this project's docker containers, volumes and local images"

re: clean up
