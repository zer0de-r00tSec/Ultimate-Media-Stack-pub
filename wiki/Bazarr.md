# Bazarr

Lädt fehlende Untertitel für alles, was Radarr und Sonarr verwalten. Adresse: `http://192.168.178.50:6767`

**Einschalten:** In der `.env` `bazarr` bei `COMPOSE_PROFILES` ergänzen, dann `docker compose up -d`.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  bazarr:                                   # Untertitel
    <<: *common
    profiles: [bazarr]
    image: lscr.io/linuxserver/bazarr:latest
    container_name: bazarr
    environment:
      <<: *env
    volumes:
      - ./config/bazarr:/config
      - ${DATA_DIR:-./data}:/data
    ports:
      - 6767:6767
```

Ab Werk gibt es keinen Login. Setzen: *Settings → Application → General → Security*.

## Einrichten

Beim ersten Öffnen startet eine kurze Tour, du kannst sie überspringen. Nach jeder Seite oben *Save* drücken.

**1. Sonarr und Radarr:** *Settings → Library*, jeweils *Enabled* anschalten. Voreingestellt ist `127.0.0.1`, das funktioniert hier nicht:

| Feld | Sonarr | Radarr |
|---|---|---|
| Address | `sonarr` | `radarr` |
| Port | `8989` | `7878` |
| API Key | aus Sonarr | aus Radarr |

*Test* drücken. Pfadzuordnungen (*Path Mappings*) brauchst du nicht, weil alle denselben Ordner `/data` sehen.

**2. Sprachen:** *Settings → Languages*

1. Bei *Languages Filter* `German` und `English` auswählen.
2. Unter *Profiles* ein Profil anlegen, z. B. `Deutsch`, und `German` hinzufügen.
3. Das Profil als Standard für Serien und Filme setzen.

**3. Anbieter:** *Settings → Providers → +*. Viele nutzen OpenSubtitles.com. Dort brauchst du ein Konto und trägst Benutzername und Passwort ein.

## Für vorhandene Filme und Serien

Das Standardprofil gilt nur für Neues. Bei bereits vorhandenen Titeln das Profil in der Liste über *Mass Edit* zuweisen.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Serien oder Filme fehlen | Adresse und API-Key prüfen, dann neu starten: `docker restart bazarr` |
| Es werden keine Untertitel gesucht | Dem Titel fehlt ein Sprachprofil |
| Anbieter wird gedrosselt | Tageslimit erreicht, Bazarr macht später weiter |
