# Heimdall

Einfache Startseite mit Links, eine schlichte Alternative zu [Homarr](Homarr). Ab Werk aus. Adresse: `http://192.168.178.50`

**Einschalten:** In der `.env` `heimdall` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  heimdall:                                 # Einfache Startseite
    <<: *common
    profiles: [heimdall]
    image: lscr.io/linuxserver/heimdall:latest
    container_name: heimdall
    environment:
      <<: *env
    volumes:
      - ./config/heimdall:/config
    ports:
      - 80:80
      - 443:443
```

## Einrichten

1. Seite öffnen, einen Login gibt es ab Werk nicht.
2. Über das Listen-Symbol eine App hinzufügen, z. B. Name `Radarr`, URL `http://192.168.178.50:7878`.

## Typische Fehler

| Problem | Lösung |
|---|---|
| `port is already allocated` | Port 80 oder 443 ist auf dem Server schon belegt, z. B. durch einen Webserver |
