# Ultimate Media Stack

Dieses Wiki erklärt jeden Container von Grund auf, mit Beispieldaten zum Abtippen.

**Neu hier?** In dieser Reihenfolge:

1. [Schnellstart](Schnellstart): installieren und starten
2. [Alles verbinden](Alles-verbinden): vom leeren Stack bis zum ersten Film
3. [Homarr](Homarr): das Dashboard einrichten
4. [Homepage](Homepage): Startseite mit allen Systemen im LAN
5. [VPN](VPN): Downloads durch ein VPN leiten (optional)

Klemmt etwas? Siehe [Fehlersuche](Fehlersuche).

## So hängt alles zusammen

```
Seerr ──Wunsch──▶ Radarr / Sonarr / Lidarr ──Auftrag──▶ qBittorrent / SABnzbd
                        ▲                                      │
                  Suchquellen                             fertige Datei
                        │                                      ▼
                    Prowlarr                          /data/torrents, /data/usenet
                                                               │ einsortiert von Radarr & Co.
                                                               ▼
                     Bazarr ──Untertitel──▶ /data/media ◀── Jellyfin / Plex
```

## Alle Container

| Container | Aufgabe | Port | Erster Login |
|---|---|---|---|
| [Homarr](Homarr) | Dashboard | 7575 | Admin selbst anlegen |
| [Homepage](Homepage) | Startseite mit allen Systemen im LAN | 3000 | keiner |
| [qBittorrent](qBittorrent) | Torrents laden | 8080 | `admin` + Passwort aus dem Log |
| [SABnzbd](SABnzbd) | Usenet laden | 8085 | keiner, Assistent startet |
| [Prowlarr](Prowlarr) | Suchquellen verwalten | 9696 | im Heimnetz keiner |
| [Radarr](Radarr) | Filme | 7878 | im Heimnetz keiner |
| [Sonarr](Sonarr) | Serien | 8989 | im Heimnetz keiner |
| [Lidarr](Lidarr) | Musik | 8686 | im Heimnetz keiner |
| [Whisparr](Whisparr) | Erwachseneninhalte | 6969 | selbst anlegen |
| [Bazarr](Bazarr) | Untertitel | 6767 | keiner |
| [Seerr](Seerr) | Wunschliste | 5055 | Konto von Jellyfin, Plex oder Emby |
| [Unpackerr](Unpackerr) | Torrents entpacken | – | – |
| [Recyclarr](Recyclarr) | Qualitätsprofile | 7982 | `RECYCLARR_USER` und `RECYCLARR_PASSWORD` aus der `.env` |
| [FlareSolverr](FlareSolverr) | Cloudflare-Hilfe für Prowlarr | nur intern | – |
| [Cleanuparr](Cleanuparr) | hängende Downloads entfernen | 11011 | Admin selbst anlegen |
| [Maintainerr](Maintainerr) | alte Medien löschen | 6246 | keiner |
| [autobrr](autobrr) | sofort auf neue Torrents reagieren | 7474 | selbst anlegen |
| [Jellyfin](Jellyfin) | Medienserver | 8096 | selbst anlegen |
| [Plex](Plex) | Medienserver | 32400 | Plex-Konto |
| [Tautulli](Tautulli) | Plex-Statistik | 8181 | `tautulli` + Passwort aus dem Log |
| [Portainer](Portainer) | Container verwalten | 9000 | Admin selbst anlegen, Token aus dem Log |
| [Watchtower](Watchtower) | automatische Updates | – | – |
| [Heimdall](Heimdall) | einfache Startseite | 80 | keiner |

## Beispieldaten in diesem Wiki

Überall gilt dieselbe Beispielumgebung. Ersetze sie durch deine Werte:

| Was | Beispiel |
|---|---|
| IP des Servers | `192.168.178.50` |
| API-Key | `1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d` |
| Eigenes Passwort | `MeinSicheresPasswort!` |

Lade nur Inhalte, die du laden darfst.
