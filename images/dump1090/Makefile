PROJECT := dump1090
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
	@podman run -it --rm --device /dev/bus/usb --name $(PROJECT) -t $(LATEST) 

run-bash:
	@podman run -it --rm --name $(PROJECT) -t $(LATEST) /bin/bash