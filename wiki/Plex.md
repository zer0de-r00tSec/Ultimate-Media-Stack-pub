# Plex

Medienserver mit Plex-Konto. Adresse: `http://192.168.178.50:32400/web`

## Einschalten

1. Auf [plex.tv/claim](https://plex.tv/claim) anmelden und den Code kopieren. Er gilt nur **4 Minuten**.
2. In die `.env` eintragen: `PLEX_CLAIM=claim-xxxxxxxxxxxxxxxxxxxx`
3. `plex` bei `COMPOSE_PROFILES` ergänzen und gleich `docker compose up -d` ausführen.

Der Code ist nur beim ersten Start nötig.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  plex:                                     # http://<Server-IP>:32400/web
    profiles: [plex]
    image: lscr.io/linuxserver/plex:latest
    container_name: plex
    network_mode: host                      # von Plex empfohlen (Geräte im LAN finden)
    environment:
      <<: *env
      VERSION: docker
      PLEX_CLAIM: ${PLEX_CLAIM:-}
    volumes:
      - ./config/plex:/config
      - ${DATA_DIR:-./data}/media:/data/media
    restart: unless-stopped
```

Plex läuft direkt im Netzwerk des Servers, damit Fernseher und Handys es finden. Deshalb erreichen es andere Container **nicht** über den Namen `plex`, sondern über die IP des Servers.

## Einrichten

Bibliotheken hinzufügen:

| Typ | Ordner |
|---|---|
| Filme | `/data/media/movies` |
| Serien | `/data/media/tv` |
| Musik | `/data/media/music` |

## Neue Filme sofort anzeigen

In Radarr und Sonarr unter *Settings → Connect → + → Plex Media Server*: Host `192.168.178.50`, Port `32400`, mit Plex anmelden, *Update Library* anhaken.

## Typische Fehler

| Problem | Lösung |
|---|---|
| `Not authorized` oder Server nicht einrichtbar | Claim-Code war abgelaufen. Container stoppen, neuen Code eintragen, wieder starten |
| Container erreichen Plex nicht | IP des Servers statt `plex` benutzen. Eine Firewall auf dem Server muss Port 32400 für Docker erlauben |
