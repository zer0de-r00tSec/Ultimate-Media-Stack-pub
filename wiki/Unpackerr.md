# Unpackerr

Manche Torrents stecken in RAR-Archiven. Unpackerr entpackt sie, damit Radarr, Sonarr und Lidarr sie übernehmen können, und räumt danach wieder auf. Für Usenet brauchst du es nicht, SABnzbd entpackt selbst.

Es gibt nichts anzuklicken, alles steht in der `.env`.

## Einrichten

1. API-Keys aus Radarr, Sonarr und Lidarr holen (*Settings → General*).
2. In die `.env` eintragen:

   ```ini
   RADARR_API_KEY=1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d
   SONARR_API_KEY=2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e
   LIDARR_API_KEY=
   ```

   Nicht benutzte Apps leer lassen.
3. `unpackerr` bei `COMPOSE_PROFILES` ergänzen.
4. `docker compose up -d`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  unpackerr:                                # Entpackt Torrent-Downloads
    <<: *common
    profiles: [unpackerr]
    image: golift/unpackerr:latest
    container_name: unpackerr
    user: ${PUID:-1000}:${PGID:-1000}
    environment:
      TZ: ${TZ:-Europe/Berlin}
      UN_RADARR_0_URL: http://radarr:7878
      UN_RADARR_0_API_KEY: ${RADARR_API_KEY:-}
      UN_RADARR_0_PATHS_0: /data/torrents
      UN_SONARR_0_URL: http://sonarr:8989
      UN_SONARR_0_API_KEY: ${SONARR_API_KEY:-}
      UN_SONARR_0_PATHS_0: /data/torrents
      UN_LIDARR_0_URL: http://lidarr:8686
      UN_LIDARR_0_API_KEY: ${LIDARR_API_KEY:-}
      UN_LIDARR_0_PATHS_0: /data/torrents
    volumes:
      - ${DATA_DIR:-./data}:/data
```

## Prüfen

`docker logs unpackerr` zeigt beim Start, welche Apps gefunden wurden.

## Typische Fehler

| Problem | Lösung |
|---|---|
| `No Starr apps or folders configured` | Keine API-Keys in der `.env`. Eintragen und `docker compose up -d` |
| Fehler `401` | API-Key ist falsch |
| Es wird nichts entpackt | Unpackerr kümmert sich nur um Downloads, die in der Warteschlange von Radarr und Co. stehen |
