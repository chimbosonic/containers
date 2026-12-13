# QBITTORRENT OCI image
![pipeline status](https://github.com/chimbosonic/containers/actions/workflows/build.yml/badge.svg?branch=main)

This is a qbittorrent OCI image built with qbittorrent-nox from https://launchpad.net/~qbittorrent-team/+archive/ubuntu/qbittorrent-stable.

Base image is ubuntu:resolute.

The image can be pulled from the following repositories:
- Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/qbittorrent)
- Quay.io [here](https://quay.io/repository/chimbosonic/qbittorrent)

Source code and pipeline can be found [here](https://github.com/chimbosonic/containers/tree/main/images/qbittorrent)

## Image Verification
The image is signed using [cosign](https://github.com/sigstore/cosign) from sigstore.

You can verify the signature with:
```bash
cosign verify chimbosonic/qbittorrent:latest \
  --certificate-identity-regexp '^https://github.com/chimbosonic/containers/\.github/workflows/build-image\.yml@refs/heads/main$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Images built before the move to https://github.com/chimbosonic/containers were signed with a key instead. You can verify those with [legacy-keys/qbittorrent.pub](../../legacy-keys/qbittorrent.pub):
```bash
cosign verify --key legacy-keys/qbittorrent.pub chimbosonic/qbittorrent:<tag>
```

## Running it
### plain podman
OCI images can't carry a healthcheck so it is set when running the container, the `--health-*` flags are optional.

Feel free to change the port and folder that contains your config and downloads.

```bash
podman run -it --rm -p 8080:8080 -v "config_dir:/home/torrent" -v "dowload_dir:/downloads" --name qbittorrent \
	--health-cmd "curl --fail -I -L 'http://127.0.0.1:8080' || exit 1" \
	--health-interval 5s --health-timeout 3s --health-start-period 5s \
	chimbosonic/qbittorrent:latest
```

### compose
```yml
qbittorrent:
    container_name: qbittorrent
    image: chimbosonic/qbittorrent:latest
    ports:
      - "52000:52000/tcp" # Bittorrent Port Set in WebUI
      - "52000:52000/udp" # Bittorrent Port Set in WebUI
      - "8080:8080/tcp" # Qbittorrent WebUI port
    volumes:
      - "config_dir:/home/torrent"
      - "dowload_dir:/downloads"
    healthcheck:
      test: ["CMD-SHELL", "curl --fail -I -L 'http://127.0.0.1:8080' || exit 1"]
      interval: 5s
      timeout: 3s
      start_period: 5s
    restart: always
```

### How to build
This will build the container.

```bash
make build
```
## Misc
Image used to be stored and built at https://gitlab.com/chimbosonic/qbittorrent-container that repo is now deprecated.
