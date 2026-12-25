# Seerr

Wunschliste für Filme und Serien. Familie und Freunde suchen einen Titel, Seerr gibt ihn an Radarr oder Sonarr weiter. Nachfolger von Overseerr und Jellyseerr. Adresse: `http://192.168.178.50:5055`

**Einschalten:** In der `.env` `seerr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  seerr:                                    # Film- und Serienwünsche
    <<: *common
    profiles: [seerr]
    image: ghcr.io/seerr-team/seerr:latest
    container_name: seerr
    init: true
    user: ${PUID:-1000}:${PGID:-1000}
    environment:
      TZ: ${TZ:-Europe/Berlin}
    volumes:
      - ./config/seerr:/app/config
    ports:
      - 5055:5055
```

## Erster Start

Richte vorher [Jellyfin](Jellyfin) oder [Plex](Plex) ein. Seerr benutzt deren Konten, einen eigenen Standard-Login gibt es nicht.

**1. Medienserver wählen und anmelden**

| | Jellyfin | Plex |
|---|---|---|
| Adresse | Host `jellyfin`, Port `8096` | Host = IP des Servers `192.168.178.50`, Port `32400` |
| Anmeldung | Admin-Konto von Jellyfin | Plex-Konto |

**2. Bibliotheken:** *Sync Libraries*, dann Filme und Serien einschalten.

**3. Radarr und Sonarr**

| Feld | Radarr | Sonarr |
|---|---|---|
| Default Server | an | an |
| Server Name | `Radarr` | `Sonarr` |
| Hostname | `radarr` | `sonarr` |
| Port | `7878` | `8989` |
| API Key | aus Radarr | aus Sonarr |
| Quality Profile | HD-1080p | HD-1080p |
| Root Folder | `/data/media/movies` | `/data/media/tv` |

Erst *Test* drücken, danach lassen sich Profil und Ordner auswählen.

## Benutzer

Unter *Users* Konten aus Jellyfin oder Plex importieren. Unter *Settings → Users* legst du fest, ob Wünsche automatisch genehmigt werden und wie viele pro Woche erlaubt sind.

## Umstieg von Overseerr oder Jellyseerr

Siehe die [Anleitung von Seerr](https://docs.seerr.dev/migration-guide/).

## Typische Fehler

| Problem | Lösung |
|---|---|
| Startet nicht, Log meldet fehlende Rechte | Der Ordner muss deinem Benutzer gehören: `sudo chown -R 1000:1000 config/seerr` |
| Wunsch genehmigt, aber nichts passiert | *Default Server* ist nicht eingeschaltet |
| Fertige Filme bleiben auf *Processing* | Bibliotheken unter *Settings → Jellyfin* oder *Plex* neu einlesen |
