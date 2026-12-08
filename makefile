COMPOSEVERSION := $(shell curl --silent https://api.github.com/repos/docker/compose/releases/latest | grep -Po '"tag_name": "\K.*\d')
OS := $(shell uname -s)
OS2 := $(shell uname -m)

all: download-compose-bin compose-file spin-up wait config render-book clean

download-compose-bin:
	echo ${OS2}
	curl -SL https://github.com/docker/compose/releases/download/${COMPOSEVERSION}/docker-compose-${OS}-${OS2} -o docker-compose2
	chmod +x docker-compose2
	
AMCAT4_VERSION := 4.2.11

compose-file:
	curl -L https://github.com/ccs-amsterdam/amcat4/releases/download/v$(AMCAT4_VERSION)/docker-compose.yml -o docker-compose-render.yml
	sed -i 's/container_name: /container_name: render-/g' docker-compose-render.yml

spin-up:
	AMCAT4_VERSION=$(AMCAT4_VERSION) ./docker-compose2 -f docker-compose-render.yml --profile deploy up -d --pull="missing" --quiet-pull

wait:
	sleep 60 # wait for container to spin-up

config:
	docker exec -t render-amcat4 amcat4 create-test-index
	
render-book:
	quarto render
	
clean:
	rm docker-compose-render.yml docker-compose2