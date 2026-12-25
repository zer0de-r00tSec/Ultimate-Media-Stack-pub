# Cleanuparr

Entfernt Downloads, die hängen, kaputt sind oder Schadsoftware enthalten. Adresse: `http://192.168.178.50:11011`

**Einschalten:** In der `.env` `cleanuparr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  cleanuparr:                               # Räumt hängende Downloads auf
    <<: *common
    profiles: [cleanuparr]
    image: ghcr.io/cleanuparr/cleanuparr:latest
    container_name: cleanuparr
    environment:
      <<: *env
      PORT: 11011
    volumes:
      - ./config/cleanuparr:/config
      - ${DATA_DIR:-./data}:/data
    ports:
      - 11011:11011
```

## Erster Start

Admin anlegen, z. B. `admin` / `MeinSicheresPasswort!`. Die Schritte für 2FA und Plex sind für den Betrieb nicht nötig.

## Einrichten

**1. Apps hinzufügen** (Radarr, Sonarr, Lidarr):

| Feld | Radarr | Sonarr |
|---|---|---|
| Instance Name | `Radarr` | `Sonarr` |
| URL | `http://radarr:7878` | `http://sonarr:8989` |
| API Key | aus Radarr | aus Sonarr |
| API Version | wie die Version deiner App, z. B. v6 | v4 |

Die Version steht in der App unter *System → Status*.

**2. Downloader hinzufügen:**

| Feld | Wert |
|---|---|
| Client Name | `qBittorrent` |
| Client Type | qBittorrent |
| Client Host | `http://qbittorrent:8080` |
| Username / Password | `admin` / `MeinSicheresPasswort!` |

**3. Queue Cleaner einschalten.** Cleanuparr vergibt Verwarnungen (*Strikes*). Mit *Max Strikes* bestimmst du, ab wann ein Download fliegt. Fang vorsichtig an und schau dir einige Tage das Log an.

**4. Malware Blocker** (optional): entfernt Downloads mit verdächtigen Dateitypen.

**Private Tracker:** Lass *Ignore Private* an. Gelöschte Torrents können dort deine Ratio verschlechtern.

Mehr dazu in der [Cleanuparr-Anleitung](https://cleanuparr.github.io/Cleanuparr/).
