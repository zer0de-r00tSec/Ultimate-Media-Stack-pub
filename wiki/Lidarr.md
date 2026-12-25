# Lidarr

Wie [Radarr](Radarr), nur für Musik. Adresse: `http://192.168.178.50:8686`

**Einschalten:** In der `.env` `lidarr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  lidarr:                                   # Musik
    <<: *common
    profiles: [lidarr]
    image: lscr.io/linuxserver/lidarr:latest
    container_name: lidarr
    environment:
      <<: *env
      LIDARR__AUTH__METHOD: Forms
      LIDARR__AUTH__REQUIRED: ${ARR_LOGIN:-DisabledForLocalAddresses}
    volumes:
      - ./config/lidarr:/config
      - ${DATA_DIR:-./data}:/data
    ports:
      - 8686:8686
```

Im Heimnetz ist kein Login nötig. Ändern: siehe [Homarr](Homarr#login-der-arr-apps).

## Einrichten

**1. Hauptordner:** *Settings → Media Management → Root Folders → +*

| Feld | Beispiel |
|---|---|
| Name | `Musik` |
| Path | `/data/media/music` |
| Quality Profile | Lossless (FLAC) oder Standard |
| Metadata Profile | Standard (nur Alben) |

**2. Downloader:** *Settings → Download Clients → +*

| Feld | qBittorrent | SABnzbd |
|---|---|---|
| Host | `qbittorrent` | `sabnzbd` |
| Port | `8080` | `8085` |
| Zugang | `admin` / `MeinSicheresPasswort!` | API-Key aus SABnzbd |
| Category | `lidarr` | `music` |

**3. Suchquellen:** Kommen von [Prowlarr](Prowlarr). API-Key: *Settings → General*.

## Ersten Künstler hinzufügen

*Add New* → Name eingeben → Künstler anklicken → Hauptordner wählen. Bei *Monitor* bestimmst du, ob alle oder nur neue Alben geladen werden.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Künstler lassen sich nicht hinzufügen | Der Metadaten-Server von Lidarr war länger gestört. Stand: [Lidarr auf GitHub](https://github.com/Lidarr/Lidarr) |
| Album wird nicht übernommen | *Activity → Queue → Manual Import* und das richtige Album zuordnen |
