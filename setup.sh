#!/usr/bin/env bash
# Legt Ordner, .env und vpn.env an. Überschreibt nichts, was schon da ist.
set -euo pipefail
cd "$(dirname "$0")"

# Bei "sudo ./setup.sh" den eigentlichen Benutzer nehmen, nicht root
uid=${SUDO_UID:-$(id -u)}
gid=${SUDO_GID:-$(id -g)}
if [ "$uid" = 0 ]; then uid=1000; gid=1000; fi

if [ ! -e .env ]; then
    sed -e "s/^PUID=.*/PUID=$uid/" -e "s/^PGID=.*/PGID=$gid/" .env.example > .env
    echo "Angelegt: .env"
fi
# Fehlende Werte ergänzen, auch in einer .env aus einer älteren Version
if ! grep -q '^HOMARR_SECRET=.' .env; then
    sed -i '/^HOMARR_SECRET=$/d' .env
    printf 'HOMARR_SECRET=%s\n' "$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')" >> .env
fi
if ! grep -qE '^SERVER_HOST=.' .env || grep -q '^SERVER_HOST=localhost$' .env; then
    ip=$(hostname -I 2>/dev/null | awk '{print $1}' || true)
    sed -i '/^SERVER_HOST=/d' .env
    printf 'SERVER_HOST=%s\n' "${ip:-localhost}" >> .env
fi
if [ ! -e vpn.env ]; then
    cp vpn.env.example vpn.env
    echo "Angelegt: vpn.env (nur für den VPN-Betrieb nötig)"
fi
chmod 600 .env vpn.env

value() { sed -n "s/^$1=//p" .env | tail -n 1; }
puid=$(value PUID); pgid=$(value PGID); data=$(value DATA_DIR)
puid=${puid:-1000}; pgid=${pgid:-1000}; data=${data:-./data}

dirs=()
for app in gluetun qbittorrent sabnzbd prowlarr radarr sonarr lidarr whisparr bazarr \
           seerr recyclarr cleanuparr maintainerr autobrr jellyfin plex tautulli \
           homarr homepage homepage/images heimdall portainer; do
    dirs+=("config/$app")
done
dirs+=("$data" "$data"/{torrents,usenet,media})
dirs+=("$data"/usenet/{incomplete,complete} "$data"/media/{movies,tv,music})

for dir in "${dirs[@]}"; do
    [ -d "$dir" ] && continue
    mkdir -p "$dir"
    # Als root angelegte Ordner dem Benutzer der Container geben
    if [ "$(id -u)" = 0 ]; then chown "$puid:$pgid" "$dir"; fi
done
# Vorlagen der Startseite, vorhandene Dateien bleiben unverändert
for file in homepage/*; do
    target=config/$file
    [ -e "$target" ] && continue
    cp "$file" "$target"
    if [ "$(id -u)" = 0 ]; then chown "$puid:$pgid" "$target"; fi
done
if [ "$(id -u)" = 0 ]; then chown "$uid:$gid" .env vpn.env; fi

echo "Fertig. Jetzt .env prüfen und dann: docker compose up -d"
