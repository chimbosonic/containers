![pipeline status](https://github.com/chimbosonic/containers/actions/workflows/build.yml/badge.svg?branch=main)
# CGIT OCI image

This is a cgit OCI image built from https://git.zx2c4.com/cgit/.

Inspired by https://github.com/oemunoz/cgit.

Base image is ubuntu:jammy and uses apache2 to run the server.

The image can be pulled from the following repositories:
- Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/cgit)
- Quay.io [here](https://quay.io/repository/chimbosonic/cgit)

Source code and pipeline can be found [here](https://github.com/chimbosonic/containers/tree/main/images/cgit)

## Image Verification
The image is signed using [cosign](https://github.com/sigstore/cosign) from sigstore.

You can verify the signature with:
```bash
cosign verify chimbosonic/cgit:latest \
  --certificate-identity-regexp '^https://github.com/chimbosonic/containers/\.github/workflows/build-image\.yml@refs/heads/main$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Images built before the move to https://github.com/chimbosonic/containers were signed with a key instead. You can verify those with [legacy-keys/cgit.pub](../../legacy-keys/cgit.pub):
```bash
cosign verify --key legacy-keys/cgit.pub chimbosonic/cgit:<tag>
```

## Running it
### plain docker
Feel free to change the port and folder that contains your repos.

```bash
docker run -it  --rm -p 80:80 -v /home/git:/mnt/git --name cgit chimbosonic/cgit:latest
```

### docker-compose
Please read docker-compose.yml before running the following

```bash
docker-compose up -d
```

### How to build
This will build the container.

```bash
make build
```

## Misc
Image used to be stored and built at https://gitlab.com/chimbosonic/cgit-container that repo is now deprecated.
