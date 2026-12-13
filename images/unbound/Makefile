PROJECT := unbound
NAME   := $(PROJECT)
TAG    := dev-$$(git rev-parse --short HEAD)
IMG    := $(NAME):$(TAG)
LATEST := $(NAME):latest-dev


.PHONY: build force-build run push

ARGS= -t $(IMG)
BUILD=@podman build
TAGS=@podman tag $(IMG) $(LATEST)

build:
	$(BUILD) $(ARGS) .
	$(TAGS)

force-build:
	$(BUILD) --no-cache $(ARGS) .
	$(TAGS)

run:
	@podman run -it -p 5353:5353 --name $(PROJECT) --rm -t $(LATEST)

run-bash:
	 @podman run -it --name $(PROJECT) --rm -t $(LATEST) /bin/ash

