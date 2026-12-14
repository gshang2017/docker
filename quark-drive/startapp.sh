#!/bin/sh

set -eu

# QuarkDrive appends QuarkDrive to the XDG downloads directory.
mkdir -p "$XDG_CONFIG_HOME"
if [ ! -e "$XDG_CONFIG_HOME/user-dirs.dirs" ]; then
    printf '%s\n' 'XDG_DOWNLOAD_DIR="$HOME/Downloads"' > "$XDG_CONFIG_HOME/user-dirs.dirs"
fi

# Xvnc does not provide the GPU buffers used by WebKitGTK's DMA-BUF renderer.
export WEBKIT_DISABLE_DMABUF_RENDERER=1
exec dbus-run-session -- /usr/bin/quark-drive
