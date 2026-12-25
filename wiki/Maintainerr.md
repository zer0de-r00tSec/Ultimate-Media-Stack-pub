# Maintainerr

Löscht Filme und Serien nach deinen Regeln, z. B. alles, was seit einem Jahr niemand gesehen hat. Adresse: `http://192.168.178.50:6246`

> **Vorsicht:** Maintainerr löscht echte Dateien. Prüfe neue Regeln erst ohne Löschung.

**Einschalten:** In der `.env` `maintainerr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  maintainerr:                              # Löscht alte Medien nach Regeln
    <<: *common
    profiles: [maintainerr]
    image: ghcr.io/maintainerr/maintainerr:latest
    container_name: maintainerr
    user: ${PUID:-1000}:${PGID:-1000}
    environment:
      TZ: ${TZ:-Europe/Berlin}
    volumes:
      - ./config/maintainerr:/opt/data
    ports:
      - 6246:6246
```

Maintainerr hat **keinen eigenen Login**. Jeder im Heimnetz kann es öffnen.

## Einrichten

**1. Medienserver:** Beim ersten Start fragt Maintainerr danach.

| | Jellyfin | Plex |
|---|---|---|
| Adresse | `http://jellyfin:8096` | Host `192.168.178.50`, Port `32400` |
| Zugang | API-Key aus Jellyfin (*Dashboard → API Keys*) | Anmeldung mit Plex-Konto |

**2. Radarr und Sonarr:** Unter *Services* hinzufügen, mit `http://radarr:7878` und `http://sonarr:8989` und dem jeweiligen API-Key.

**3. Seerr** (optional): `http://seerr:5055`. Dann können Regeln berücksichtigen, wer einen Titel gewünscht hat.

## Erste Regel

Unter *Rules* eine Regel anlegen, z. B. für Filme, die vor über 90 Tagen hinzugefügt und nie angesehen wurden.

1. Als Aktion zuerst *Do nothing* wählen.
2. Regel laufen lassen und unter *Collections* ansehen, welche Titel sie trifft.
3. Erst wenn die Liste stimmt, auf Löschen umstellen. Lass eine Frist von z. B. 30 Tagen, damit alle die Titel noch sehen können.

Alle Regeln und Felder erklärt die [Maintainerr-Dokumentation](https://docs.maintainerr.info/).
