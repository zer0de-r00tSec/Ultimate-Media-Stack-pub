# Recyclarr

Überträgt die Qualitätsprofile der [TRaSH-Guides](https://trash-guides.info/) nach Radarr und Sonarr, auch die für deutsche Tonspuren. Adresse: `http://192.168.178.50:7982`

## Einschalten

1. Einen Key erzeugen und in die `.env` eintragen. Er muss mindestens 32 Zeichen lang sein, sonst startet Recyclarr nicht. Benutzer und Passwort sind für die Weboberfläche:

   ```bash
   openssl rand -hex 32
   ```

   ```ini
   RECYCLARR_API_KEY=hier-das-ergebnis-einfügen
   RECYCLARR_USER=admin
   RECYCLARR_PASSWORD=MeinSicheresPasswort!
   ```

2. `recyclarr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

Der erste Start dauert länger, weil Recyclarr die Guides herunterlädt.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  recyclarr:                                # Qualitätsprofile nach TRaSH-Guides
    <<: *common
    profiles: [recyclarr]
    image: ghcr.io/recyclarr/recyclarr:9    # es gibt kein "latest"
    container_name: recyclarr
    user: ${PUID:-1000}:${PGID:-1000}
    environment:
      TZ: ${TZ:-Europe/Berlin}
      RECYCLARR_API_KEY: ${RECYCLARR_API_KEY:-}   # Pflicht, frei wählbar
      RECYCLARR_AUTH_USERNAME: ${RECYCLARR_USER:-}       # Login der Weboberfläche,
      RECYCLARR_AUTH_PASSWORD: ${RECYCLARR_PASSWORD:-}   # beide setzen oder beide leer
    volumes:
      - ./config/recyclarr:/config
    ports:
      - 7982:7982
```

## Deutsche Profile einrichten

**1. Vorlagen erzeugen** (Beispiel 1080p):

```bash
docker exec recyclarr recyclarr config create -t radarr-german-hd-bluray-web
docker exec recyclarr recyclarr config create -t sonarr-german-hd-bluray-web
```

Alle Vorlagen zeigt `docker exec recyclarr recyclarr config list templates`. Für 4K gibt es z. B. `radarr-german-uhd-bluray-web`.

**2. Adresse und Key eintragen.** Die Dateien liegen in `./config/recyclarr/configs/`. Nur diese beiden Zeilen ändern:

```yaml
radarr:
  radarr-german-hd-bluray-web:
    base_url: http://radarr:7878
    api_key: 1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d
```

Für Sonarr entsprechend `http://sonarr:8989` und dessen Key.

**3. Eine Minute warten**, so lange braucht Recyclarr, um neue Dateien einzulesen. Dann erst ansehen, danach übertragen:

```bash
docker exec recyclarr recyclarr sync --preview
docker exec recyclarr recyclarr sync
```

**4. Benutzen:** In Radarr und Sonarr steht jetzt unter *Settings → Profiles* das Profil `[German] HD Bluray + WEB`. Wähle es bei neuen Titeln und in [Seerr](Seerr) aus.

Danach gleicht Recyclarr jede Nacht um Mitternacht selbst ab.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Container startet immer wieder neu | `docker logs recyclarr`. Meist fehlt `RECYCLARR_API_KEY`, ist zu kurz, oder GitHub ist nicht erreichbar |
| `sync` meldet falsche Adresse | `base_url` muss den Containernamen enthalten, nicht `localhost` |
| `No instances are configured on the server` | Recyclarr hat die Dateien noch nicht eingelesen. Eine Minute warten |
| Weboberfläche meldet `Sign-in is not set up` | `RECYCLARR_USER` und `RECYCLARR_PASSWORD` in der `.env` setzen, dann `docker compose up -d` |
