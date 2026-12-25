# Portainer

Verwaltet alle Container im Browser: Logs, Konsole, Speicher. Für reines Starten und Stoppen reicht [Homarr](Homarr). Adresse: `http://192.168.178.50:9000`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  portainer:                                # Container verwalten
    <<: *common
    image: portainer/portainer-ce:latest
    container_name: portainer
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - ./config/portainer:/data
    ports:
      - 9000:9000
```

## Erster Start

Du hast **5 Minuten** nach dem Start, danach sperrt sich Portainer.

1. Token anzeigen:

   ```bash
   docker logs portainer 2>&1 | grep setup_token
   ```

2. `http://192.168.178.50:9000` öffnen, Benutzer `admin`, ein Passwort mit mindestens 12 Zeichen und den Token eintragen.

Zu spät? `docker restart portainer`, dann den **neuen** Token benutzen.

## Wichtig

- Portainer hat volle Kontrolle über Docker und damit praktisch über den ganzen Server. Nimm ein starkes Passwort und gib den Port nie im Router frei.
- Ändere Container nicht in Portainer, sondern in der `.env` oder den Compose-Dateien. Beim nächsten `docker compose up -d` wären die Änderungen sonst weg.

Brauchst du Portainer nicht, kannst du es stoppen: `docker compose stop portainer`. Nach dem nächsten `docker compose up -d` läuft es wieder.
