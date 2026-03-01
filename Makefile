# Makefile — Sega Mega Drive / SGDK via Docker
#
# Usage:
#   make          — build out/rom.bin
#   make clean    — remove build artefacts
#
# Requires Docker with image ghcr.io/stephane-d/sgdk pulled:
#   docker pull ghcr.io/stephane-d/sgdk

DOCKER_IMAGE := ghcr.io/stephane-d/sgdk
DOCKER_FLAGS := --rm -v "$(shell pwd)":/src

.PHONY: all clean

all:
	docker run $(DOCKER_FLAGS) $(DOCKER_IMAGE) make -f /sgdk/makefile

clean:
	docker run $(DOCKER_FLAGS) $(DOCKER_IMAGE) make -f /sgdk/makefile clean
