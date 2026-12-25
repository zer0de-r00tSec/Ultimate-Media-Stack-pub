# Radarr

Sucht Filme, schickt sie an den Downloader und sortiert sie ein. Adresse: `http://192.168.178.50:7878`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  radarr:                                   # Filme
    <<: *common
    image: lscr.io/linuxserver/radarr:latest
    container_name: radarr
    environment:
      <<: *env
      RADARR__AUTH__METHOD: Forms
      RADARR__AUTH__REQUIRED: ${ARR_LOGIN:-DisabledForLocalAddresses}
    volumes:
      - ./config/radarr:/config
      - ${DATA_DIR:-./data}:/data
    ports:
      - 7878:7878
```

Im Heimnetz ist kein Login nötig. Ändern: siehe [Homarr](Homarr#login-der-arr-apps).

## Einrichten

**1. Hauptordner:** *Settings → Media Management → Add Root Folder* → `/data/media/movies`

**2. Benennung:** Auf derselben Seite *Rename Movies* anhaken. Unter *Show Advanced* muss *Use Hardlinks instead of Copy* an sein.

**3. Downloader:** *Settings → Download Clients → +*

| Feld | qBittorrent | SABnzbd |
|---|---|---|
| Host | `qbittorrent` | `sabnzbd` |
| Port | `8080` | `8085` |
| Zugang | `admin` / `MeinSicheresPasswort!` | API-Key aus SABnzbd |
| Category | `radarr` | `movies` |

**4. Suchquellen:** Kommen von [Prowlarr](Prowlarr). Den API-Key dafür findest du unter *Settings → General*.

**5. Qualität:** *Settings → Profiles*. Für den Anfang reicht `HD-1080p`. Deutsche Profile richtet [Recyclarr](Recyclarr) ein.

## Ersten Film hinzufügen

*Add New* → Titel eingeben → Film anklicken:

| Feld | Beispiel |
|---|---|
| Root Folder | `/data/media/movies` |
| Monitor | Movie Only |
| Minimum Availability | Released |
| Quality Profile | HD-1080p |
| Start search for missing movie | an |

## Vorhandene Filme übernehmen

Filme nach `/data/media/movies/Titel (Jahr)/` legen, dann *Library Import* und den Ordner auswählen.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Download fertig, Film fehlt | *Activity → Queue*, über das gelbe Symbol fahren. Oft stimmt der Titel nicht, dann *Manual Import* |
| `Path does not exist` | Der Downloader speichert nicht unter `/data` |
| Datei belegt doppelt Platz | Downloads und Medien liegen auf verschiedenen Laufwerken |
| `No indexers available` | In Prowlarr unter *Settings → Apps* Radarr hinzufügen |
| Meldung `Allowed Hosts is not configured` | Nur ein Hinweis. Unter *Settings → General* kannst du IP und Namen eintragen, z. B. `192.168.178.50,radarr` |
