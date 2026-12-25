# FlareSolverr

Manche Suchseiten schützt Cloudflare mit einer Browser-Prüfung. FlareSolverr öffnet sie in einem echten Browser und reicht das Ergebnis an Prowlarr weiter. Schalte es nur ein, wenn eine Quelle es wirklich braucht, denn es kostet viel Arbeitsspeicher.

**Einschalten:** In der `.env` `flaresolverr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  flaresolverr:                             # Cloudflare-Hilfe für Prowlarr
    <<: *common                             # ohne Login, daher kein offener Port
    profiles: [flaresolverr]
    image: ghcr.io/flaresolverr/flaresolverr:latest
    container_name: flaresolverr
    environment:
      TZ: ${TZ:-Europe/Berlin}
```

FlareSolverr hat keinen Login und ist deshalb nur für die anderen Container erreichbar.

## Mit Prowlarr verbinden

1. In [Prowlarr](Prowlarr): *Settings → Indexers → + → FlareSolverr*

   | Feld | Wert |
   |---|---|
   | Name | `FlareSolverr` |
   | Tags | `flare` |
   | Host | `http://flaresolverr:8191/` |
   | Request Timeout | `60` |

2. *Test*, dann *Save*.
3. Bei der betroffenen Suchquelle denselben Tag `flare` eintragen. Ohne gleichen Tag wird FlareSolverr nicht benutzt.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Quelle meldet weiter Cloudflare | Tag fehlt bei der Quelle. Nicht jede Prüfung lässt sich lösen, dann hilft nur eine andere Quelle |
| Zeitüberschreitung | *Request Timeout* auf `120` erhöhen |
