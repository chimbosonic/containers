# Vendored SDRplay RSP API

`SDRplay_RSP_API-Linux-3.15.2.run` used to be fetched at build time from:

    https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-3.15.2.run

That URL now returns HTTP 404 and broke the container build. The installer is
vendored here so the build no longer depends on SDRplay's download plumbing.

## Why the old URL broke

The release was *not* withdrawn. SDRplay retired the whole `/software/*.run`
path (3.15.1, 3.14.0 and friends all 404 too) and moved downloads behind a
WordPress Download Manager plugin, which redirects to a OneDrive/SharePoint
link carrying a short-lived `tempauth` token:

    https://sdrplay.com/download/hardware-api-linux/?wpdmdl=1906
      -> 302 -> sdrplaylimited659-my.sharepoint.com/.../download.aspx?...&tempauth=<JWT>

The token expires roughly an hour after it is issued, so the final URL cannot be
pinned in a Containerfile. The `?wpdmdl=1906` URL does work with `curl -sL`, but it
depends on their plugin, their OneDrive tenant and an opaque package ID, any of
which can change without notice — hence vendoring.

## Version status

3.15.2 is the current release. Checked 2026-09-07: https://sdrplay.com/hardware-api/
states "The current version is 3.15", and the file served by the link above is
byte-for-byte identical to the copy in this directory (`content-disposition`
gives `SDRplay_RSP_API-Linux-3.15.2.run`, 511429 bytes).

## Provenance

Recovered from the Internet Archive snapshot taken 2026-08-05:

    https://web.archive.org/web/20260805142854id_/https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-3.15.2.run

Verified authentic two ways:

- The `amd64` payload is byte-for-byte identical to the binaries in
  `chimbosonic/dump1090:sha-63a7f37214569ec902e49da969d06ce442722459`, the image
  built from the original SDRplay URL.
- The whole installer is byte-for-byte identical to the one SDRplay serves today
  via the Download Manager link above.

## Checksums

Installer (`--tar -xvf` payload is a makeself 2.3.0 archive,
label `SDRplay RSP API Install Package V3.15 (installer v2)`):

    sha256  3a97ca764263bbe76fb0f2220e6408942357e8864c19e1408a6d6987af382fe3  SDRplay_RSP_API-Linux-3.15.2.run

Extracted payload:

    sha256  f77317e56b0b068672d888cc547dff019b9bd3bcca5fb328ebf5da60def056fd  amd64/libsdrplay_api.so.3.15
    sha256  532fd2400db3ef22c88e32c1ad9e8538b00406d9455932464f76307d2e61bd1a  amd64/sdrplay_apiService
    sha256  0ed3a5b3965d5c6fdfe49dbf6a05096b1bc6f188b3da073c2ca33a5dcd96bf5c  arm64/libsdrplay_api.so.3.15
    sha256  6f66cea632d90bb3e39dbe8d042ed986ff9931bff7c36d4546c6806edaa46107  arm64/sdrplay_apiService
    sha256  e72b55593d8375bd8897c5be53c915a620377747e9d83e823126b2c21bed976b  armhf/libsdrplay_api.so.3.15
    sha256  533f115a036ec84c9db8109f603d5da48d9de21c805c592b8dc526bc337c35ea  armhf/sdrplay_apiService

To re-verify against upstream:

    curl -sL "https://sdrplay.com/download/hardware-api-linux/?wpdmdl=1906" | sha256sum

## Licence

This is proprietary SDRplay software, not covered by this repository's LICENSE.
See `sdrplay_license.txt` for the SDRplay Limited end user licence agreement.
Note that the grant covers public display and performance in Object form and
does not explicitly grant redistribution rights.
