REGISTRY ?= ghcr.io
IMAGE ?= php
VERSION ?= latest

FULL_IMAGE = $(REGISTRY)/speniti/devcontainers/$(IMAGE)

.PHONY: build tag push clean help list

build:
	@echo "Building $(FULL_IMAGE):latest..."
	docker build -t $(FULL_IMAGE):latest ./src/$(IMAGE)

tag:
	@echo "Tagging $(FULL_IMAGE):$(VERSION)..."
	docker tag $(FULL_IMAGE):latest $(FULL_IMAGE):$(VERSION)

push:
	@echo "Pushing $(FULL_IMAGE):$(VERSION)..."
	docker push $(FULL_IMAGE):$(VERSION)

clean:
	@echo "Removing $(FULL_IMAGE) images..."
	docker rmi $(FULL_IMAGE):$(VERSION) || true

list:
	@echo "Available images:"
	@for img in $$(ls -d src/*/ 2>/dev/null | xargs -n1 basename); do \
		echo "  - $$img"; \
	done

help:
	@echo "Available targets:"
	@echo "  make build                 - Build :latest image"
	@echo "  make tag                   - Tag :latest image to specific version"
	@echo "  make push                  - Push specific version"
	@echo "  make clean                 - Remove local images"
	@echo "  make list                  - List available images"
	@echo ""
	@echo "Variables:"
	@echo "  IMAGE      - Image name (php, node...) - default: php"
	@echo "  VERSION    - Image version - default: latest"
	@echo "  REGISTRY   - Registry - default: ghcr.io"
	@echo ""
	@echo "Examples:"
	@echo "  make build IMAGE=php"
	@echo "  make build IMAGE=php VERSION=8.5"
	@echo "  make build IMAGE=node VERSION=lts"
	@echo "  make list-images"
