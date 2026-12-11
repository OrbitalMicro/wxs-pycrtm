VERSION?=test

all: pygems-base crtm-builder

pygems-base:
	docker buildx build  -t pycrtm-base:${VERSION} --target pygems-base --platform linux/amd64 --progress=plain  .

crtm-builder:
	docker buildx build  -t crtm-builder:${VERSION} --target crtm-builder --platform linux/amd64 --progress=plain .


.PHONY: pygems-base crtm-builder