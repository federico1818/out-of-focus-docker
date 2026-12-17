# Out of Focus - Docker

## Configuración inicial

1. Copiar `.env.example` a `.env` y ajustar los valores:

```sh
cp .env.example .env
```

2. Estructura esperada de carpetas dentro de `out-of-focus/`:

```text
out-of-focus/
├── back/       # Backend TypeScript (juego en tiempo real)
├── databases/  # Datos persistentes de PostgreSQL
├── front/      # Frontend Angular
└── docker/     # Este directorio
```

## Inicializar proyectos

### Crear proyecto Angular (`../front`)

```sh
docker run -it --rm \
  -u $(id -u):$(id -g) \
  -v "$(pwd)/../front:/srv" \
  -w /srv \
  node:24.24 \
  bash -c '
    npm config set prefix /tmp/.npm-global &&
    export PATH=/tmp/.npm-global/bin:$PATH &&
    npm install -g @angular/cli@22.3.2 &&
    ng new out-of-focus-front --defaults --skip-git --directory=.
  '
```

### Inicializar backend TypeScript (`../back`)

```sh
docker run -it --rm \
  -u $(id -u):$(id -g) \
  -v "$(pwd)/../back:/app" \
  -w /app \
  node:24.24 \
  bash -c '
    npm init -y &&
    npm install -D typescript tsx @types/node &&
    npx tsc --init
  '
```

## Comandos útiles

```sh
make start            # Levanta todos los servicios
make stop             # Detiene los servicios
make in-back          # Abre bash en el contenedor del backend
make in-angular       # Abre bash en el contenedor de Angular
make in-db            # Abre sh en el contenedor de PostgreSQL
make install-back     # Instala dependencias npm del backend
make install-angular  # Instala dependencias npm del frontend
make log-back         # Sigue los logs del backend
make log-angular      # Sigue los logs de Angular
```
