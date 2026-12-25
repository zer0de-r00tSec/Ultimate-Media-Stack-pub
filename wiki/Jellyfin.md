# Jellyfin

Medienserver, kostenlos und ohne Konto bei einem Anbieter. Adresse: `http://192.168.178.50:8096`

**Einschalten:** In der `.env` `jellyfin` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  jellyfin:
    <<: *common
    profiles: [jellyfin]
    image: lscr.io/linuxserver/jellyfin:latest
    container_name: jellyfin
    environment:
      <<: *env
    volumes:
      - ./config/jellyfin:/config
      - ${DATA_DIR:-./data}/media:/data/media
    ports:
      - 8096:8096
```

## Erster Start

1. Servername und Sprache wählen.
2. Admin anlegen, z. B. `admin` / `MeinSicheresPasswort!`.
3. Medienbibliotheken hinzufügen:

   | Typ | Ordner |
   |---|---|
   | Filme | `/data/media/movies` |
   | Serien | `/data/media/tv` |
   | Musik | `/data/media/music` |

4. Sprache und Land für die Metadaten: Deutsch, Deutschland.
5. Assistent abschließen und anmelden.

## API-Key für andere Apps

*Dashboard → API Keys → +*. Gebraucht z. B. von [Maintainerr](Maintainerr) und [Homarr](Homarr).

## Neue Filme sofort anzeigen

In Radarr und Sonarr unter *Settings → Connect → + → Emby / Jellyfin*: Host `jellyfin`, Port `8096`, API-Key eintragen, *Update Library* anhaken.

## Umwandeln mit der Grafikkarte

Kann ein Gerät ein Format nicht abspielen, rechnet Jellyfin es um. Das geht mit einer Intel- oder AMD-Grafikeinheit deutlich schneller. Lege dafür eine Datei `docker-compose.override.yml` an:

```yaml
services:
  jellyfin:
    devices:
      - /dev/dri:/dev/dri
```

In der `.env` die Datei bei `COMPOSE_FILE` ergänzen, z. B. `docker-compose.yml:docker-compose.override.yml`. Nach `docker compose up -d` in Jellyfin unter *Dashboard → Playback → Transcoding* VAAPI oder QSV wählen.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Bibliothek bleibt leer | Ordner falsch oder Dateien gehören einem anderen Benutzer. `PUID` und `PGID` prüfen |
| Film ruckelt | Umwandlung überlastet den Server. Grafikkarte einrichten oder eine andere App zum Abspielen nehmen |
