# Watchtower

Prüft alle 6 Stunden, ob es neue Versionen gibt, und aktualisiert die Container automatisch. Der Stack benutzt den [gepflegten Nachfolger](https://github.com/nicholas-fedor/watchtower) des eingestellten Originals. Es gibt keine Weboberfläche.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  watchtower:                               # Automatische Updates (gepflegter Fork)
    <<: *common
    image: nickfedor/watchtower:latest
    container_name: watchtower
    environment:
      TZ: ${TZ:-Europe/Berlin}
      WATCHTOWER_CLEANUP: "true"
      WATCHTOWER_POLL_INTERVAL: 21600       # alle 6 Stunden
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
```

Watchtower aktualisiert **alle** Container auf dem Server, auch solche, die nicht zu diesem Stack gehören.

## Anpassen

**Einen Container ausnehmen:** In einer `docker-compose.override.yml`:

```yaml
services:
  jellyfin:
    labels:
      com.centurylinklabs.watchtower.enable: "false"
```

Die Datei muss in der `.env` bei `COMPOSE_FILE` stehen, z. B. `docker-compose.yml:docker-compose.override.yml`.

**Log ansehen:** `docker logs watchtower`

**Von Hand aktualisieren:**

```bash
docker compose pull
docker compose up -d
```

## Typische Fehler

| Problem | Lösung |
|---|---|
| Nach einem Update geht eine App nicht mehr | Log der App ansehen. In der Compose-Datei statt `latest` die letzte funktionierende Version eintragen |
| Im VPN-Betrieb sind die Downloader nach einem Update nicht erreichbar | `docker compose up -d` verbindet sie neu mit Gluetun |
