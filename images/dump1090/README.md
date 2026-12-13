![pipeline status](https://github.com/chimbosonic/containers/actions/workflows/build.yml/badge.svg?branch=main)
# dump1090 OCI image

This is a dump1090 with SDRplay support OCI image built using https://github.com/SDRplay/dump1090.

Base image is `debian:trixie-slim`.

The SDRplay RSP API installer (v3.15.2, the current release) is vendored in [`vendor/`](vendor/)
because SDRplay retired the direct download URL in favour of a token-gated one. See
[`vendor/README.md`](vendor/README.md) for provenance and checksums.

The image can be pulled from the following repositories:
- Docker Hub [here](https://hub.docker.com/repository/docker/chimbosonic/dump1090)
- Quay.io [here](https://quay.io/repository/chimbosonic/dump1090)

Source code and pipeline can be found [here](https://github.com/chimbosonic/containers/tree/main/images/dump1090)

## Image Verification

The image is signed using [cosign](https://github.com/sigstore/cosign) from sigstore.

You can verify the signature with:

```bash
cosign verify chimbosonic/dump1090:latest \
  --certificate-identity-regexp '^https://github.com/chimbosonic/containers/\.github/workflows/build-image\.yml@refs/heads/main$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Images built before the move to https://github.com/chimbosonic/containers were signed with a key instead. You can verify those with [legacy-keys/dump1090.pub](../../legacy-keys/dump1090.pub):
```bash
cosign verify --key legacy-keys/dump1090.pub chimbosonic/dump1090:<tag>
```

## Running it

### plain podman

Dump1090 needs access to your USB devices

```bash
podman run --rm -it --device /dev/bus/usb chimbosonic/dump1090:latest
```

### How to build

This will build the container.

```bash
make build
```

### NOTES

dump1090's internal webserver is bad and currently broken. This container includes the HTML stuff but I wouldn't recommend it.
You could host the `js` and `gmap.html` on its own http server and refer to the `data/*.json` endpoint.

I run `mikenye/readsb-protobuf` from https://github.com/sdr-enthusiasts/docker-readsb-protobuf and have it connect to dump1090 (sadly it can't use the RSP1A directly). I then have readsb host the webserver and also push the metrics to influx and grafana.

I also had luck with https://github.com/claws/dump1090-exporter allowing to export dump1090's data to prometheus.

I would share how all of this connects but all my code is specific to my environment. If you have any questions I can try and answer them.

All credit to the maintainers of [dump1090](https://github.com/SDRplay/dump1090).
