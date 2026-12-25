# 🧱 zer0.de's Docker Media Stack

Ein selbstgehostetes Medien-Ökosystem mit Docker Compose: suchen, laden, einsortieren und abspielen.
Das VPN für die Downloader ist **optional** und lässt sich mit einer Zeile zuschalten.

Jeden Container von Grund auf erklärt das [Wiki](https://github.com/zer0de-r00tSec/Ultimate-Media-Stack-pub/wiki).

---

## 🚀 Schnellstart

Voraussetzung: Linux mit [Docker](https://docs.docker.com/engine/install/) und Docker Compose ab Version 2.24.4.

```bash
git clone https://github.com/zer0de-r00tSec/Ultimate-Media-Stack-pub.git
cd Ultimate-Media-Stack-pub
./setup.sh              # legt Ordner, .env und vpn.env an, überschreibt nichts
nano .env               # Container auswählen, VPN an/aus, SERVER_HOST prüfen
docker compose up -d
```

Danach `http://<Server-IP>:7575` öffnen und das [Dashboard einrichten](#-dashboard).

Wie du die Apps miteinander verbindest, zeigt Schritt für Schritt [Alles verbinden](https://github.com/zer0de-r00tSec/Ultimate-Media-Stack-pub/wiki/Alles-verbinden) im Wiki.

---

## 📦 Was macht was?

### Immer dabei

| Container | Aufgabe | Adresse | Erster Login |
|---|---|---|---|
| **Homarr** | Dashboard: alles auf einer Seite, Container starten und stoppen | `http://<Server-IP>:7575` | Admin legst du beim ersten Öffnen an |
| **Homepage** | Startseite: alle Systeme im LAN und alle Apps | `http://<Server-IP>:3000` | keiner |
| qBittorrent | Lädt Torrents | `http://<Server-IP>:8080` | `admin`, Passwort steht im Log: `docker logs qbittorrent` |
| SABnzbd | Lädt aus dem Usenet | `http://<Server-IP>:8085` | Keiner, der Einrichtungsassistent startet |
| Prowlarr | Verwaltet Suchquellen (Indexer) für alle *arr-Apps | `http://<Server-IP>:9696` | Im Heimnetz keiner |
| Radarr | Sucht und sortiert Filme | `http://<Server-IP>:7878` | Im Heimnetz keiner |
| Sonarr | Sucht und sortiert Serien | `http://<Server-IP>:8989` | Im Heimnetz keiner |
| Portainer | Container verwalten | `http://<Server-IP>:9000` | Admin selbst anlegen, siehe unten |
| Watchtower | Aktualisiert alle Container automatisch (alle 6 Stunden) | keine | keiner |

- **qBittorrent:** Setz unter *Einstellungen → WebUI* ein eigenes Passwort. Sonst gibt es bei jedem Start ein neues.
- **Portainer:** Der Admin muss innerhalb von 5 Minuten nach dem Start angelegt werden. Den dafür nötigen Token zeigt `docker logs portainer 2>&1 | grep setup_token`. Zeit abgelaufen? `docker restart portainer`.

### Zuschaltbar

Die Namen kommen mit Komma getrennt in die `.env`, z. B. `COMPOSE_PROFILES=lidarr,bazarr,seerr` (das ist auch die Voreinstellung).

| Name | Aufgabe | Adresse |
|---|---|---|
| `lidarr` | Sucht und sortiert Musik | `http://<Server-IP>:8686` |
| `bazarr` | Lädt Untertitel für Radarr und Sonarr | `http://<Server-IP>:6767` |
| `seerr` | Wunschliste für Filme und Serien (Nachfolger von Overseerr und Jellyseerr) | `http://<Server-IP>:5055` |
| `unpackerr` | Entpackt Torrent-Downloads. Braucht die API-Keys in der `.env` | keine |
| `recyclarr` | Überträgt Qualitätsprofile nach TRaSH-Guides. Braucht `RECYCLARR_API_KEY` in der `.env`, für die Weboberfläche auch `RECYCLARR_USER` und `RECYCLARR_PASSWORD` | `http://<Server-IP>:7982` |
| `flaresolverr` | Hilft Prowlarr bei Seiten mit Cloudflare-Schutz | nur intern: `http://flaresolverr:8191` |
| `cleanuparr` | Räumt hängende Downloads auf | `http://<Server-IP>:11011` |
| `maintainerr` | Löscht alte Medien nach deinen Regeln | `http://<Server-IP>:6246` |
| `autobrr` | Reagiert sofort auf neue Torrents | `http://<Server-IP>:7474` |
| `whisparr` | Wie Radarr, für Erwachseneninhalte | `http://<Server-IP>:6969` |
| `jellyfin` | Medienserver, kostenlos und ohne Konto | `http://<Server-IP>:8096` |
| `plex` | Medienserver mit Plex-Konto | `http://<Server-IP>:32400/web` |
| `tautulli` | Statistik für Plex | `http://<Server-IP>:8181` |
| `heimdall` | Einfache Startseite, Alternative zu Homarr | `http://<Server-IP>` |

---

## 🏠 Dashboard

Homarr zeigt alle Apps auf einer Seite. Ein Klick öffnet die App mit ihren Einstellungen, Radarr, Sonarr, Prowlarr und Lidarr im Heimnetz ohne weiteren Login.

**Einrichten:** `http://<Server-IP>:7575` öffnen (nicht `localhost`) und einen Admin mit starkem Passwort anlegen. Homarr findet die laufenden Container im Schritt *Connect* von selbst.

- Die API-Keys stehen in jeder App unter *Settings → General*. Apps, für die du keinen Key einträgst, überspringt Homarr. Sie lassen sich später hinzufügen.
- Bei **SABnzbd** schlägt Homarr Port 8080 vor. Ändere ihn auf **8085**.

**Starten und stoppen:** *Verwaltung → Tools → Docker*, Container anhaken, *Start*, *Stop* oder *Restart* wählen. *Remove* wird zwar angezeigt, ist hier aber gesperrt.

### Startseite mit allen Systemen im LAN

`http://<Server-IP>:3000` zeigt die Apps des Stacks mit ihrem Status von selbst an. Router, NAS, Drucker und alles andere in deinem Netz trägst du einmal in `config/homepage/services.yaml` ein. Beispiele und Hintergrundbild: siehe [Homepage im Wiki](https://github.com/zer0de-r00tSec/Ultimate-Media-Stack-pub/wiki/Homepage).

Zum Starten und Stoppen der Container bleibt Homarr zuständig.

### Login der *arr-Apps

Radarr, Sonarr, Prowlarr und Lidarr fragen im Heimnetz nicht nach einem Passwort. **Jeder in deinem Netz kann sie öffnen und ändern**, auch Gäste im selben WLAN. Willst du das nicht:

1. In jeder App unter *Settings → General → Security* Benutzer und Passwort anlegen.
2. In der `.env` `ARR_LOGIN=Enabled` setzen, dann `docker compose up -d`.

Whisparr unterstützt diese Einstellung nicht und fragt beim ersten Öffnen selbst danach. qBittorrent, Portainer, Seerr und die Medienserver behalten ihren eigenen Login.

---

## 🔒 VPN ein- und ausschalten

Ohne VPN sehen andere Torrent-Nutzer **deine echte IP-Adresse**.

**Einschalten:**

1. `vpn.env` ausfüllen. Beispiele für WireGuard und eigene `.ovpn`-Dateien stehen drin, alle Anbieter im [Gluetun-Wiki](https://github.com/qdm12/gluetun-wiki).
2. In der `.env` diese Zeile setzen:
   ```
   COMPOSE_FILE=docker-compose.yml:docker-compose.vpn.yml
   ```
3. `docker compose up -d`

**Ausschalten:** `COMPOSE_FILE=docker-compose.yml` setzen, dann `docker compose up -d --remove-orphans`.

**Prüfen, ob es wirkt:** Der Befehl muss die IP des VPN zeigen, nicht deine eigene.

```bash
docker exec qbittorrent curl -s https://ipinfo.io/ip
```

Gut zu wissen:

- Nur qBittorrent und SABnzbd laufen durch das VPN. Prowlarr, Radarr und die anderen nutzen deine normale Leitung.
- Bricht das VPN ab, haben die beiden Downloader kein Internet.
- Portweiterleitung unterstützt Gluetun direkt bei PIA, ProtonVPN, Perfect Privacy und PrivateVPN. Mullvad bietet sie nicht mehr an und funktioniert nur noch mit WireGuard.

---

## 🔗 Container miteinander verbinden

Die Container erreichen sich über ihren Namen, **nicht** über `localhost`. Das gilt mit und ohne VPN.

| Ziel | Host | Port |
|---|---|---|
| qBittorrent | `qbittorrent` | 8080 |
| SABnzbd | `sabnzbd` | 8085 |
| Prowlarr | `prowlarr` | 9696 |
| Radarr | `radarr` | 7878 |
| Sonarr | `sonarr` | 8989 |
| Lidarr | `lidarr` | 8686 |

Plex läuft direkt im Netzwerk des Servers. Trag dort als Host die IP des Servers ein.

---

## 📁 Ordner

```
./
├── config/              # Einstellungen der Container
└── data/                # in allen Containern: /data (Ort änderbar über DATA_DIR)
    ├── torrents/        # Downloads von qBittorrent
    ├── usenet/
    │   ├── incomplete/
    │   └── complete/    # Downloads von SABnzbd
    └── media/
        ├── movies/      # Hauptordner in Radarr:  /data/media/movies
        ├── tv/          # Hauptordner in Sonarr:  /data/media/tv
        └── music/       # Hauptordner in Lidarr:  /data/media/music
```

Downloads und Medien müssen auf demselben Laufwerk liegen. Dann übernehmen Radarr und Sonarr Torrents per Hardlink: Die Datei belegt nur einmal Platz und kann weiter geteilt werden.

---

## 🛡 Sicherheit

- Der Stack ist für dein Heimnetz gedacht. Gib die Ports **nie** im Router frei, die *arr-Apps haben dort keinen Login. Für Zugriff von unterwegs nimm ein eigenes VPN wie WireGuard oder Tailscale.
- Homepage hat keinen Login. Jeder im Heimnetz sieht damit die Liste deiner Systeme.
- Homarr und Homepage erreichen Docker nur über einen Filter (`socket-proxy`): Container ansehen, Logs lesen, starten, stoppen, neu starten. Dabei sind auch die Umgebungsvariablen der Container sichtbar, also auch VPN-Zugangsdaten. Nimm für Homarr ein starkes Passwort.
- Ändere `HOMARR_SECRET` in der `.env` nicht, sonst kann Homarr die gespeicherten API-Keys nicht mehr lesen.
- Portainer und Watchtower haben Zugriff auf den Docker-Socket und damit praktisch Root-Rechte auf dem Server. Nimm für Portainer ein starkes Passwort.
- `.env` und `vpn.env` enthalten Zugangsdaten und werden von Git ignoriert.

---

## 📜 Lizenz

Made with ❤️ by zer0.de
Feel free to fork, improve, or open issues.
