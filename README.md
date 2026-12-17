# ft_transcendence — Transcendence1

Proyecto final del Common Core de 42 (jocorrea42). Esta es la versión
canónica; el repo `transcendence` es una copia histórica anterior.

## Qué contiene la pila de la raíz

- **Backend** (`backend/`): Django 5.1 + DRF + SimpleJWT + Channels/Daphne.
  Registro, login con OTP por email, OAuth de 42, amigos y presencia
  online/offline por websocket, historial de partidas.
- **Torneo** (`tournament/`): segundo servicio Django (gunicorn) que crea
  torneos y registra sus partidas sobre la misma base de datos.
- **Frontend** (`frontend/`): SPA en JavaScript vanilla (módulos ES y web
  components) servida por nginx con HTTPS autofirmado en el puerto 3042.
  Pong local 1 contra 1, contra IA, multijugador local y torneos.
- **Base de datos** (`postgres/`): PostgreSQL.

Nota honesta: en el código de la raíz no hay chat de mensajería ni Pong
online remoto; el websocket es de presencia de amigos y el Pong es
local / contra IA / torneo local.

## Cómo arrancar (Docker)

1. Copia `.env.example` a `.env` en la raíz y rellena valores nuevos y
   propios (contraseñas, `SECRET_KEY`, credenciales de 42 y de email).
   Nunca subas el `.env` real a git.
2. `make up` levanta los 4 servicios; la web queda en
   `https://localhost:3042` (certificado autofirmado).
3. `make down` para el proyecto. `make clean` borra solo los
   contenedores, volúmenes e imágenes locales de este proyecto.

## Estructura histórica

`srcs/`, `tournament_last/`, `Django/` y `Old/` son generaciones
anteriores del mismo proyecto que conviven en el repo; la pila viva es
la de la raíz (`backend/`, `frontend/`, `tournament/`, `postgres/`).

Proyecto escolar ya evaluado; no está pensado para producción.
