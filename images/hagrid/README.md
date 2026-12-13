![pipeline status](https://github.com/chimbosonic/containers/actions/workflows/build.yml/badge.svg?branch=main)
# Hagrid OCI image

This is a Hagrid OCI image built using https://gitlab.com/hagrid-keyserver/hagrid.

Base image is `rust:slim`.

The image can be pulled from the following repositories:
- Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/hagrid)
- Quay.io [here](https://quay.io/repository/chimbosonic/hagrid)

Source code and pipeline can be found [here](https://github.com/chimbosonic/containers/tree/main/images/hagrid)

## Image Verification

The image is signed using [cosign](https://github.com/sigstore/cosign) from sigstore.

You can verify the signature with:

```bash
cosign verify chimbosonic/hagrid:latest \
  --certificate-identity-regexp '^https://github.com/chimbosonic/containers/\.github/workflows/build-image\.yml@refs/heads/main$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Images built before the move to https://github.com/chimbosonic/containers were signed with a key instead. You can verify those with [legacy-keys/hagrid.pub](../../legacy-keys/hagrid.pub):
```bash
cosign verify --key legacy-keys/hagrid.pub chimbosonic/hagrid:<tag>
```

## Running it

### plain docker

```bash
docker run --rm -it -p 8080:8080\
	-v $(shell pwd)/data:/var/lib/hagrid\
	chimbosonic/hagrid:latest
```

### How to build

This will build the container.

```bash
make build
```

On first run it will poplate the data folder with the default distribution files I recommend editing them.

The Rocket.toml contains the config of hagrid and should also be changed accordingly.

All credit goes to the maintainers of [Hagrid](https://gitlab.com/hagrid-keyserver/hagrid)
