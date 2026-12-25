# SABnzbd

Lädt aus dem Usenet. Du brauchst dafür einen Usenet-Anbieter und mindestens einen Usenet-Indexer. Adresse: `http://192.168.178.50:8085`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  sabnzbd:                                  # Usenet-Client
    <<: *common
    image: lscr.io/linuxserver/sabnzbd:latest
    container_name: sabnzbd
    environment:
      <<: *env
    volumes:
      - ./config/sabnzbd:/config
      - ./scripts/sabnzbd-init.sh:/custom-cont-init.d/sabnzbd-init.sh:ro  # Port 8085, Speicherort
      - ${DATA_DIR:-./data}:/data
    ports:
      - 8085:8085
```

Das Skript `sabnzbd-init.sh` setzt Port 8085, die Ordner unter `/data/usenet` und beim allerersten Start die Kategorien `movies`, `tv` und `music`.

## Erster Start

Der Assistent öffnet sich von selbst:

1. Sprache wählen, *Start Wizard*.
2. Zugang deines Usenet-Anbieters eintragen. Beispiel:

   | Feld | Wert |
   |---|---|
   | Host | `news.beispiel-anbieter.de` |
   | Username | `meinbenutzer` |
   | Password | `meinpasswort` |
   | SSL | an |
   | Port | `563` |
   | Connections | höchstens so viele, wie dein Vertrag erlaubt, z. B. `20` |

3. *Test Server*, dann weiter bis zum Ende.

SABnzbd hat ab Werk **keinen Login**. Ein Passwort setzt du unter *Config → General → SABnzbd Username / Password*.

## Einstellungen

| Ort | Einstellung | Wert |
|---|---|---|
| Config → Folders | Temporary Download Folder | `/data/usenet/incomplete` (schon gesetzt) |
| Config → Folders | Completed Download Folder | `/data/usenet/complete` (schon gesetzt) |
| Config → Categories | `movies`, `tv`, `music` | je ein gleichnamiger Ordner (schon gesetzt) |
| Config → General | API Key | hier kopieren |

Hattest du SABnzbd schon vor diesem Stack, prüfe die Kategorien selbst: Sie müssen vorhanden sein, sonst lehnen Radarr und Co. die Verbindung ab.

## Verbinden

In [Radarr](Radarr), [Sonarr](Sonarr) und [Lidarr](Lidarr) unter *Settings → Download Clients → + → SABnzbd*: Host `sabnzbd`, Port `8085`, dein API-Key, Kategorie `movies`, `tv` oder `music`.

## Typische Fehler

| Problem | Lösung |
|---|---|
| `Category does not exist` in Radarr | Kategorie unter *Config → Categories* anlegen |
| `Access denied - Hostname verification failed` | Unter *Config → Special → host_whitelist* den benutzten Namen ergänzen. `sabnzbd` ist schon drin, IP-Adressen gehen immer |
| `Too many connections` | Weniger Verbindungen beim Server eintragen |
