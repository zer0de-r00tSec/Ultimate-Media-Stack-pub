#!/bin/bash
# Läuft vor jedem Start von SABnzbd im Container.
# 1. Legt Port 8085 fest. Standard wäre 8080, der im VPN-Modus schon
#    qBittorrent gehört, weil sich beide dort ein Netzwerk teilen.
# 2. Erlaubt Zugriffe über den Namen "sabnzbd", sonst weist SABnzbd
#    Radarr, Sonarr & Co. ab.
# 3. Speichert unter /data/usenet statt in /config oder /downloads.
#    Eigene Pfade unter /data bleiben.
# 4. Legt beim allerersten Start die Kategorien an, die Radarr, Sonarr und
#    Lidarr erwarten.
set -e
ini=/config/sabnzbd.ini

if [ ! -s "$ini" ]; then
    cat > "$ini" <<'INI'
[misc]
port = 8085
host_whitelist = sabnzbd,
download_dir = /data/usenet/incomplete
complete_dir = /data/usenet/complete
[categories]
[[*]]
name = *
priority = 0
pp = 3
script = None
[[movies]]
name = movies
dir = movies
[[tv]]
name = tv
dir = tv
[[music]]
name = music
dir = music
INI
    chown "${PUID:-1000}:${PGID:-1000}" "$ini"
    exit 0
fi

# Nur im Abschnitt [misc], denn auch die Usenet-Server haben ein "port"
misc='/^\[misc\]/,/^\[[^[]/'
sed -i -E \
    -e "$misc s#^port *=.*#port = 8085#" \
    -e "$misc s#^download_dir *= *(Downloads|/downloads|/incomplete)(/.*)?\$#download_dir = /data/usenet/incomplete#" \
    -e "$misc s#^complete_dir *= *(Downloads|/downloads)(/.*)?\$#complete_dir = /data/usenet/complete#" \
    "$ini"
if ! grep -qE '^host_whitelist *=.*\bsabnzbd\b' "$ini"; then
    sed -i -E "$misc s#^host_whitelist *= *(.*)\$#host_whitelist = sabnzbd, \1#" "$ini"
fi
