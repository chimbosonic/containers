![pipeline status](https://github.com/chimbosonic/containers/actions/workflows/build.yml/badge.svg?branch=main)
# containers

This repo contains all the OCI images I maintain. They used to live in their own repos but there are too many of them now so they are all built from here.

Images:
- [cgit](images/cgit/README.md) - Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/cgit), Quay.io [here](https://quay.io/repository/chimbosonic/cgit)
- [dump1090](images/dump1090/README.md) - Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/dump1090), Quay.io [here](https://quay.io/repository/chimbosonic/dump1090)
- [hagrid](images/hagrid/README.md) - Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/hagrid), Quay.io [here](https://quay.io/repository/chimbosonic/hagrid)
- [qbittorrent](images/qbittorrent/README.md) - Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/qbittorrent), Quay.io [here](https://quay.io/repository/chimbosonic/qbittorrent)
- [unbound](images/unbound/README.md) - Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/unbound), Quay.io [here](https://quay.io/repository/chimbosonic/unbound)
- [veilid](images/veilid/README.md) - Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/veilid), Quay.io [here](https://quay.io/repository/chimbosonic/veilid)

All images are rebuilt every Sunday so they pick up base image updates. On a push only the images that changed get rebuilt.

## Image Verification

The images are signed using [cosign](https://github.com/sigstore/cosign) from sigstore in keyless mode, so there is no key to download.

You can verify the signature with:

```bash
cosign verify chimbosonic/<image>:latest \
  --certificate-identity-regexp '^https://github.com/chimbosonic/containers/\.github/workflows/build-image\.yml@refs/heads/main$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Images built before the move to this repo were signed with a key per image. Those keys are in [legacy-keys](legacy-keys/).

## How to build

This will build an image.

```bash
make build IMAGE=<image>
```

`make list` shows the images. You can also just run `make build` inside `images/<image>`.

## Adding an image

Create `images/<image>/` with a `Containerfile` and an `image.json`:

```json
{ "name": "<image>", "description": "<description>", "platforms": "linux/amd64" }
```

`name` has to match the directory name. The pipeline picks it up from there.
