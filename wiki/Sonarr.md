# Sonarr

Wie [Radarr](Radarr), nur für Serien. Lädt neue Folgen automatisch nach der Ausstrahlung. Adresse: `http://192.168.178.50:8989`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  sonarr:                                   # Serien
    <<: *common
    image: lscr.io/linuxserver/sonarr:latest
    container_name: sonarr
    environment:
      <<: *env
      SONARR__AUTH__METHOD: Forms
      SONARR__AUTH__REQUIRED: ${ARR_LOGIN:-DisabledForLocalAddresses}
    volumes:
      - ./config/sonarr:/config
      - ${DATA_DIR:-./data}:/data
    ports:
      - 8989:8989
```

Im Heimnetz ist kein Login nötig. Ändern: siehe [Homarr](Homarr#login-der-arr-apps).

## Einrichten

**1. Hauptordner:** *Settings → Media Management → Add Root Folder* → `/data/media/tv`

**2. Benennung:** Auf derselben Seite *Rename Episodes* anhaken.

**3. Downloader:** *Settings → Download Clients → +*

| Feld | qBittorrent | SABnzbd |
|---|---|---|
| Host | `qbittorrent` | `sabnzbd` |
| Port | `8080` | `8085` |
| Zugang | `admin` / `MeinSicheresPasswort!` | API-Key aus SABnzbd |
| Category | `tv-sonarr` | `tv` |

**4. Suchquellen:** Kommen von [Prowlarr](Prowlarr). API-Key: *Settings → General*.

## Erste Serie hinzufügen

*Add New* → Titel eingeben → Serie anklicken:

| Feld | Beispiel | Bedeutung |
|---|---|---|
| Root Folder | `/data/media/tv` | |
| Monitor | All Episodes | *Future Episodes* lädt nur neue Folgen |
| Quality Profile | HD-1080p | |
| Series Type | Standard | *Anime* für Anime, *Daily* für tägliche Sendungen |
| Season Folder | an | ein Ordner je Staffel |

*Start search for missing episodes* lädt auch alte Folgen. Bei langen Serien kommt dabei viel zusammen.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Folge wird nicht gefunden | Lupe neben der Folge (*Interactive Search*) zeigt alle Treffer und den Ablehnungsgrund |
| Falsche Folgen bei Anime | *Series Type* auf *Anime* stellen |
| Download fertig, Folge fehlt | *Activity → Queue*, dann *Manual Import* |
