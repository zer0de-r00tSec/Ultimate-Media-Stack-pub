# Schnellstart

## 1. Voraussetzungen

- Ein Linux-Server mit [Docker](https://docs.docker.com/engine/install/) und Docker Compose ab Version 2.24.4. Prüfen: `docker compose version`
- Dein Benutzer darf Docker benutzen, sonst vor jeden Befehl `sudo` setzen.
- Ein Laufwerk, auf dem Downloads **und** Medien zusammen Platz haben.

## 2. Herunterladen und vorbereiten

```bash
git clone https://github.com/zer0de-r00tSec/Ultimate-Media-Stack-pub.git
cd Ultimate-Media-Stack-pub
./setup.sh
```

`setup.sh` legt alle Ordner sowie `.env` und `vpn.env` an. Es überschreibt nichts, du kannst es jederzeit noch einmal starten.

## 3. `.env` anpassen

`nano .env` öffnen. Beispiel:

```ini
COMPOSE_FILE=docker-compose.yml
COMPOSE_PROFILES=lidarr,bazarr,seerr,jellyfin
PUID=1000
PGID=1000
TZ=Europe/Berlin
DATA_DIR=/mnt/medien
SERVER_HOST=192.168.178.50
```

| Einstellung | Bedeutung |
|---|---|
| `COMPOSE_FILE` | mit oder ohne [VPN](VPN) |
| `COMPOSE_PROFILES` | welche Zusatz-Container laufen |
| `PUID`, `PGID` | Benutzer, dem die Dateien gehören. Werte zeigt der Befehl `id` |
| `DATA_DIR` | Ordner für Downloads und Medien |
| `SERVER_HOST` | IP des Servers, für die Links im Dashboard. `setup.sh` trägt sie ein, prüf sie kurz |

Hast du `DATA_DIR` geändert, starte `./setup.sh` noch einmal, damit die Ordner dort entstehen.

## 4. Starten

```bash
docker compose up -d
docker compose ps
```

Alle Container sollten `Up` zeigen. Weiter mit [Alles verbinden](Alles-verbinden).

## Befehle für den Alltag

| Zweck | Befehl |
|---|---|
| Status ansehen | `docker compose ps` |
| Log eines Containers | `docker logs radarr` |
| Einen Container neu starten | `docker restart radarr` |
| Alles stoppen | `docker compose down` |
| Nach Änderungen an der `.env` | `docker compose up -d --remove-orphans` |

Einen Container abschalten: Namen aus `COMPOSE_PROFILES` entfernen, dann `docker compose stop radarr && docker compose rm radarr` mit dem jeweiligen Namen. Die Einstellungen in `./config` bleiben liegen.

## Sichern

Alle Einstellungen liegen in `./config`, `.env` und `vpn.env`:

```bash
docker compose stop
sudo tar czf backup.tar.gz config .env vpn.env
docker compose start
```

Die Datei enthält Passwörter und API-Keys, bewahre sie sicher auf.
