# Whisparr

Verwaltet Erwachseneninhalte, aufgebaut wie [Sonarr](Sonarr). Adresse: `http://192.168.178.50:6969`

**Einschalten:** In der `.env` `whisparr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  whisparr:                                 # Erwachseneninhalte
    <<: *common
    profiles: [whisparr]
    image: ghcr.io/hotio/whisparr:latest
    container_name: whisparr
    environment:
      <<: *env
    volumes:
      - ./config/whisparr:/config
      - ${DATA_DIR:-./data}:/data
    ports:
      - 6969:6969
```

## Erster Start

Whisparr verlangt beim ersten Öffnen einen Login:

| Feld | Beispiel |
|---|---|
| Authentication Method | Forms (Login Page) |
| Authentication Required | Enabled |
| Username / Password | `admin` / `MeinSicheresPasswort!` |

Die Einstellung `ARR_LOGIN` aus der `.env` wirkt hier nicht.

## Einrichten

1. Ordner auf dem Server anlegen: `mkdir -p data/media/xxx` (oder unter deinem `DATA_DIR`)
2. *Settings → Media Management → Add Root Folder* → `/data/media/xxx`
3. *Settings → Download Clients*: Host `qbittorrent`, Port `8080`, Kategorie `whisparr`. Für SABnzbd erst eine Kategorie `whisparr` in SABnzbd anlegen.
4. In [Prowlarr](Prowlarr) unter *Settings → Apps* Whisparr mit `http://whisparr:6969` und dem API-Key hinzufügen.

Binde `/data/media/xxx` in [Jellyfin](Jellyfin) oder [Plex](Plex) als eigene Bibliothek ein und gib sie nur den passenden Benutzern frei.
