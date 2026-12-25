# autobrr

Lauscht auf die Ankündigungen von Torrent-Trackern und schickt passende Torrents sofort an Radarr, Sonarr oder qBittorrent. Lohnt sich vor allem bei privaten Trackern, bei denen die ersten Minuten für die Ratio zählen. Adresse: `http://192.168.178.50:7474`

**Einschalten:** In der `.env` `autobrr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  autobrr:                                  # Schnelle Reaktion auf neue Torrents
    <<: *common
    profiles: [autobrr]
    image: ghcr.io/autobrr/autobrr:latest
    container_name: autobrr
    user: ${PUID:-1000}:${PGID:-1000}
    environment:
      TZ: ${TZ:-Europe/Berlin}
    volumes:
      - ./config/autobrr:/config
    ports:
      - 7474:7474
```

## Erster Start

Konto anlegen, z. B. `admin` / `MeinSicheresPasswort!`.

## Einrichten

**1. Ziel hinzufügen:** *Settings → Clients → Add new*

| Feld | Radarr | qBittorrent |
|---|---|---|
| Type | Radarr | qBittorrent |
| Host | `http://radarr:7878` | `http://qbittorrent:8080` |
| Zugang | API-Key | `admin` / `MeinSicheresPasswort!` |

**2. Tracker:** *Settings → Indexers → Add new*. Welche Daten nötig sind (IRC-Name, Passkey), steht auf der Seite deines Trackers.

**3. Filter:** *Filters → Add new*

| Feld | Beispiel |
|---|---|
| Name | `Filme 1080p` |
| Indexers | dein Tracker |
| Resolutions | 1080p |
| Actions | Typ Radarr, Client `Radarr` |

Geht der Torrent an Radarr, entscheidet Radarr selbst, ob der Film gebraucht wird. Der Filter darf also großzügig sein.

Mehr dazu in der [autobrr-Dokumentation](https://autobrr.com/).
