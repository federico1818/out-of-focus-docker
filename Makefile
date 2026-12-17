SHELL = /bin/sh

.PHONY: start stop in-back in-angular in-db install-back install-angular log-back log-angular

start:
	@docker-compose -f ./docker-compose.yml -p oof up -d

stop:
	@docker-compose -f ./docker-compose.yml -p oof down

in-back:
	@docker exec -it oof-back bash

in-angular:
	@docker exec -it oof-angular bash

in-db:
	@docker exec -it oof-db sh

install-back:
	@docker run -it --rm -u 1000:1000 -v "./../back:/app" -w /app node:24.24 bash -c \
	"npm config set prefix /tmp/.npm-global && export PATH=/tmp/.npm-global/bin:\$$PATH && \
	npm install"

install-angular:
	@docker run -it --rm -u 1000:1000 -v "./../front:/srv" -w /srv node:24.24 bash -c \
	"npm config set prefix /tmp/.npm-global && export PATH=/tmp/.npm-global/bin:\$$PATH && \
	npm install"

log-back:
	@docker logs -f oof-back

log-angular:
	@docker logs -f oof-angular
