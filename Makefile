IMAGES := $(notdir $(wildcard images/*))

.PHONY: list build force-build run run-bash

list:
	@echo $(IMAGES)

build force-build run run-bash:
	@test -n "$(IMAGE)" || (echo "usage: make $@ IMAGE=<one of: $(IMAGES)>" && exit 1)
	@$(MAKE) -C images/$(IMAGE) $@
