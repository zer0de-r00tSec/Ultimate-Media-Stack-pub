#!/bin/bash
# Läuft vor jedem Start von qBittorrent im Container.
# Das Image speichert ab Werk nach /downloads. Diesen Ordner gibt es hier nicht,
# Downloads wären beim nächsten Update weg. Eigene Pfade unter /data bleiben.
set -e
conf=/config/qBittorrent/qBittorrent.conf
[ -f "$conf" ] || exit 0
sed -i -E \
    -e 's#^(Session\\DefaultSavePath|Downloads\\SavePath)=/downloads(/.*)?$#\1=/data/torrents/#' \
    -e 's#^(Session\\TempPath|Downloads\\TempPath)=/(downloads|incomplete)(/.*)?$#\1=/data/torrents/incomplete/#' \
    "$conf"
