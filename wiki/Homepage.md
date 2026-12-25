# Homepage

Startseite: alle Systeme im LAN und alle Apps des Stacks mit Status. Adresse: `http://192.168.178.50:3000`, kein Login.

[Homarr](Homarr) bleibt fürs Starten und Stoppen der Container zuständig.

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  homepage:                                 # Startseite: Stack und Systeme im LAN
    <<: *common
    image: ghcr.io/gethomepage/homepage:latest
    container_name: homepage
    environment:
      <<: *env
      HOMEPAGE_ALLOWED_HOSTS: ${SERVER_HOST:-localhost}:3000,localhost:3000   # erlaubte Adressen im Browser
    volumes:
      - ./config/homepage:/app/config       # Vorlagen aus ./homepage, kopiert setup.sh
      - ./config/homepage/images:/app/public/images:ro   # eigenes Hintergrundbild
    ports:
      - 3000:3000
    networks:
      - media
      - socket
    depends_on:
      - socket-proxy
```

## Erster Start

1. `./setup.sh` starten. Es kopiert die Vorlagen nach `config/homepage/`.
2. `docker compose up -d`
3. `http://192.168.178.50:3000` öffnen.

Die Apps des Stacks erscheinen von selbst, auch später zugeschaltete. Grüner Punkt heißt: Container läuft.

## Eigene Systeme eintragen

Router, NAS, Drucker, Kameras, alles, was eine IP hat. Das geht auch über mehrere Netze oder VLANs, solange der Server sie erreicht. In `config/homepage/services.yaml` eintragen:

```yaml
- Eigene Systeme:
    - Router:
        icon: mdi-router-wireless-#39ff14
        href: http://192.168.178.1
        description: FRITZ!Box
        ping: 192.168.178.1
    - NAS:
        icon: mdi-nas-#39ff14
        href: http://192.168.178.20:5000
        description: Dateien und Backups
        ping: 192.168.178.20
    - Drucker:
        icon: mdi-printer-#39ff14
        ping: 192.168.178.35
```

| Zeile | Bedeutung |
|---|---|
| `href` | Adresse beim Anklicken, weglassen bei Geräten ohne Weboberfläche |
| `ping` | IP für die Online-Anzeige |
| `icon` | Symbol, siehe unten |

Speichern, dann `docker compose restart homepage`. Einrücken nur mit Leerzeichen, nicht mit Tabs. Symbole: [Dashboard Icons](https://dashboardicons.com) (z. B. `unraid.svg`) oder [Material Design Icons](https://pictogrammers.com/library/mdi/) mit `mdi-` davor.

## Aussehen

Ab Werk schwarz mit leuchtendem Grün.

| Was | Wo |
|---|---|
| Hintergrundbild | Bild als `config/homepage/images/background.jpg` speichern, dann `docker compose restart homepage` |
| Helligkeit des Bildes | `brightness` in `config/homepage/settings.yaml`: 50, 75, 90 oder 95, kleiner ist dunkler. Andere Werte wirken nicht |
| Akzentfarbe | `--neon` in `config/homepage/custom.css` |
| Reihenfolge der Gruppen | `layout` in `config/homepage/settings.yaml` |

Nach jeder Änderung: `docker compose restart homepage`

## Typische Fehler

| Problem | Lösung |
|---|---|
| `Host validation failed` | Du öffnest eine andere Adresse als die in `SERVER_HOST`. Diese in der `.env` anpassen, dann `docker compose up -d` |
| `port is already allocated` | Port 3000 ist belegt, z. B. durch Grafana. In der `docker-compose.yml` `3005:3000` eintragen und beide `:3000` bei `HOMEPAGE_ALLOWED_HOSTS` auf `:3005` ändern |
| Gerät ist an, der Punkt bleibt rot | Es beantwortet keinen Ping (oft Windows), oder eine Firewall zwischen den Netzen blockt ihn |
| Hintergrundbild erscheint spät | Viele eingetragene Geräte sind nicht erreichbar, der Browser wartet erst deren Pings ab |
| Beispielinhalte statt deiner Apps | Der Container lief vor `./setup.sh`. `config/homepage` löschen, `./setup.sh` starten, `docker compose restart homepage` |
