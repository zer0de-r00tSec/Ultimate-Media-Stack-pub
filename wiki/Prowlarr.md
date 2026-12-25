# Prowlarr

Verwaltet deine Suchquellen (Indexer) an einer Stelle und verteilt sie an Radarr, Sonarr, Lidarr und Whisparr. Adresse: `http://192.168.178.50:9696`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  prowlarr:                                 # Indexer für alle *arr-Apps
    <<: *common
    image: lscr.io/linuxserver/prowlarr:latest
    container_name: prowlarr
    environment:
      <<: *env
      PROWLARR__AUTH__METHOD: Forms
      PROWLARR__AUTH__REQUIRED: ${ARR_LOGIN:-DisabledForLocalAddresses}
    volumes:
      - ./config/prowlarr:/config
    ports:
      - 9696:9696
```

Prowlarr läuft auch mit eingeschaltetem VPN über deine normale Leitung.

## Suchquellen hinzufügen

1. *Indexers → Add Indexer*
2. Namen eintippen, auswählen und ausfüllen. Je nach Quelle brauchst du API-Key, Benutzername oder Cookie von deren Webseite.
3. *Test*. Bei grünem Haken *Save*.

Beispiel für einen Usenet-Indexer, der nicht in der Liste steht (*Generic Newznab*):

| Feld | Wert |
|---|---|
| Name | `Mein Indexer` |
| URL | `https://api.beispiel-indexer.de` |
| API Key | aus deinem Profil dort |

## Apps verbinden

*Settings → Apps → +*

| Feld | Radarr | Sonarr | Lidarr |
|---|---|---|---|
| Sync Level | Full Sync | Full Sync | Full Sync |
| Prowlarr Server | `http://prowlarr:9696` | `http://prowlarr:9696` | `http://prowlarr:9696` |
| Server der App | `http://radarr:7878` | `http://sonarr:8989` | `http://lidarr:8686` |
| API Key | aus Radarr | aus Sonarr | aus Lidarr |

Mit *Sync App Indexers* überträgst du sofort. In den Apps heißen die Quellen dann `Name (Prowlarr)`. Ändere sie nur in Prowlarr.

## Seiten mit Cloudflare-Schutz

Siehe [FlareSolverr](FlareSolverr).

## Typische Fehler

| Problem | Lösung |
|---|---|
| Verbindung zur App schlägt fehl | `localhost` durch den Containernamen ersetzen, API-Key prüfen |
| Quelle erscheint nicht in einer App | Die Quelle bietet keine passende Kategorie an, z. B. nur Serien |
| `Cloudflare` in der Fehlermeldung | [FlareSolverr](FlareSolverr) einrichten |
| Quelle zeitweise abgeschaltet | Zu viele Fehler oder Anfragen. Prowlarr versucht es später selbst wieder |
