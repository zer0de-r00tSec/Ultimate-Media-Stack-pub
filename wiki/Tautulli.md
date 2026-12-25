# Tautulli

Statistik für [Plex](Plex): wer schaut was, wann und wie. Adresse: `http://192.168.178.50:8181`

**Einschalten:** In der `.env` `tautulli` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  tautulli:                                 # Plex-Statistik
    <<: *common
    profiles: [tautulli]
    image: lscr.io/linuxserver/tautulli:latest
    container_name: tautulli
    environment:
      <<: *env
    volumes:
      - ./config/tautulli:/config
    ports:
      - 8181:8181
```

## Erster Start

1. Zugangsdaten aus dem Log holen:

   ```bash
   docker logs tautulli 2>&1 | grep -i "password"
   ```

   Der Benutzer heißt `tautulli`, das Passwort wird zufällig erzeugt.
2. Anmelden und dem Assistenten folgen.
3. Mit dem Plex-Konto anmelden und den Server eintragen:

   | Feld | Wert |
   |---|---|
   | Plex IP Address or Hostname | `192.168.178.50` |
   | Port | `32400` |

   Nicht `localhost` oder `plex` eintragen, siehe [Plex](Plex).
4. Danach unter *Settings → Web Interface* ein eigenes Passwort setzen.
