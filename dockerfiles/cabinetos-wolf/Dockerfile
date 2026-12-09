# CabinetOS frontend and libretro cores as a Wolf app.
#
# The CabinetOS image has too many layers for FROM or COPY --from, so only the
# layers with the cores, system files and frontend are pulled, by digest, from
# manifest sha256:f31d4a29e837004e8e83b2ac23fcf24eb59137a71a12e9448f26040cc03e2101.

ARG BASE_APP_IMAGE=ghcr.io/games-on-whales/base-app@sha256:5720379cbb0bd503d53e2501b09b209fb2c5ced2bc3024b5a512f090dde47631

FROM gcr.io/go-containerregistry/crane:debug AS fetch
SHELL ["/busybox/sh", "-o", "pipefail", "-ec"]

ARG CABINETOS_REPO=ghcr.io/mmagtech/cabinetos
ARG CABINETOS_LAYERS="\
sha256:57e0dfb3e0c68f2c0364051ac38c9e58156e0233ee205f22ac9c91a996ce28f6 \
sha256:25f70d7516a1686bc9f25e983ff769d4de20e4f55275a573fdb9f55497a196df \
sha256:78c2683058bcbdff841070fd876c5cb3d1f3f8f25ac4fb34b99553a9b7f438ed"

RUN mkdir /stage \
    && for d in ${CABINETOS_LAYERS}; do crane blob "${CABINETOS_REPO}@${d}" | tar -xz -C /stage; done \
    && rm -rf /stage/usr/libexec

# Must match the frontend's Fedora release (45).
FROM ${BASE_APP_IMAGE}

RUN dnf install -y \
      SDL3 SDL3_image \
      mesa-libEGL mesa-libGLES vulkan-loader \
      freetype libjpeg-turbo libpng \
      libcurl json-c libarchive \
      zlib-ng-compat libzip alsa-lib systemd-libs pipewire-libs \
      google-noto-sans-fonts google-noto-sans-cjk-fonts \
      plutovg plutosvg libpcap libshaderc \
      iproute \
    && dnf clean all

COPY --from=fetch /stage/usr /usr

# Stub so the first-run network check passes without NetworkManager.
COPY --chmod=755 nmcli /usr/bin/nmcli

COPY --chmod=755 startup-app.sh /opt/gow/startup-app.sh
