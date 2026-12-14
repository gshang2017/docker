FROM scratch AS quark-package

ADD --checksum=sha256:58641aaff346d5707332700eb9b2cf87dc4c7dffc34b82f179f5edced318c7f9 \
    https://github.com/xingzhe11011/quark-drive/releases/download/v0.2.0/QuarkDrive_0.2.0_amd64.deb /quark-drive.deb
ADD --checksum=sha256:5334ca64b209347d5553d409c80fd2adbfed76ddbd76918fe1189bb42f4c632b \
    https://raw.githubusercontent.com/xingzhe11011/quark-drive/561ff6d1415c5f7e5be7533cc5ff2719fbe7f352/LICENSE /LICENSE

FROM jlesage/baseimage-gui:debian-13-v4.14.0

ENV TZ=Asia/Shanghai \
    LANG=C.UTF-8 \
    DISPLAY_WIDTH=1280 \
    DISPLAY_HEIGHT=900

# Debian package scripts need /var/log, whose symlink target is absent at build time.
RUN --mount=from=quark-package,target=/mnt/quark-package \
    --mount=type=tmpfs,target=/var/log \
    apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates dbus-x11 fonts-wqy-zenhei pcmanfm xdg-desktop-portal-gtk \
        /mnt/quark-package/quark-drive.deb \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* \
 && install -Dm644 /mnt/quark-package/LICENSE /usr/share/doc/quark-drive/copyright \
 && set-cont-env APP_NAME QuarkDrive \
 && set-cont-env APP_VERSION 0.2.0

COPY root/ /
COPY --chmod=755 startapp.sh /startapp.sh
