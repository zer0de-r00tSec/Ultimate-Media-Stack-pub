# Alles verbinden

Vom leeren Stack bis zum ersten Film, in der richtigen Reihenfolge. Beispiel-IP: `192.168.178.50`.

**Wichtigste Regel:** Im Browser benutzt du die IP des Servers. Zwischen den Containern benutzt du den **Containernamen**, nie `localhost`. Das gilt mit und ohne VPN.

| Von Container zu | Host | Port |
|---|---|---|
| qBittorrent | `qbittorrent` | 8080 |
| SABnzbd | `sabnzbd` | 8085 |
| Prowlarr | `prowlarr` | 9696 |
| Radarr | `radarr` | 7878 |
| Sonarr | `sonarr` | 8989 |
| Lidarr | `lidarr` | 8686 |

## 1. Downloader einrichten

Du brauchst mindestens einen: [qBittorrent](qBittorrent) für Torrents oder [SABnzbd](SABnzbd) fürs Usenet. Folge der jeweiligen Seite, bis du ein eigenes Passwort (qBittorrent) oder den API-Key (SABnzbd) hast.

## 2. API-Keys sammeln

In Radarr, Sonarr und Lidarr unter *Settings → General → API Key*. In SABnzbd unter *Config → General → API Key*.

## 3. Radarr: Ordner und Downloader

`http://192.168.178.50:7878`

1. *Settings → Media Management → Add Root Folder* → `/data/media/movies`
2. *Settings → Download Clients → + → qBittorrent*

   | Feld | Wert |
   |---|---|
   | Host | `qbittorrent` |
   | Port | `8080` |
   | Username | `admin` |
   | Password | `MeinSicheresPasswort!` |
   | Category | `radarr` |

3. Für Usenet zusätzlich *+ → SABnzbd*

   | Feld | Wert |
   |---|---|
   | Host | `sabnzbd` |
   | Port | `8085` |
   | API Key | Key aus SABnzbd |
   | Category | `movies` |

4. Jeweils *Test*, dann *Save*.

## 4. Sonarr und Lidarr genauso

| | Sonarr | Lidarr |
|---|---|---|
| Hauptordner | `/data/media/tv` | `/data/media/music` |
| Kategorie qBittorrent | `tv-sonarr` | `lidarr` |
| Kategorie SABnzbd | `tv` | `music` |

## 5. Prowlarr: Suchquellen verteilen

`http://192.168.178.50:9696`

1. *Indexers → Add Indexer*: deine Suchquellen eintragen.
2. *Settings → Apps → + → Radarr*

   | Feld | Wert |
   |---|---|
   | Sync Level | `Full Sync` |
   | Prowlarr Server | `http://prowlarr:9696` |
   | Radarr Server | `http://radarr:7878` |
   | API Key | Key aus Radarr |

3. Dasselbe für Sonarr (`http://sonarr:8989`) und Lidarr (`http://lidarr:8686`).

Danach tauchen die Suchquellen von selbst in Radarr, Sonarr und Lidarr auf. Dort musst du keine eintragen.

## 6. Testen

1. In Radarr *Add New*, Film suchen, Hauptordner `/data/media/movies` und ein Qualitätsprofil wählen, *Start search for missing movie* anhaken, hinzufügen.
2. Unter *Activity → Queue* erscheint der Download.
3. Ist er fertig, liegt der Film unter `/data/media/movies/Filmname (Jahr)/`.

## 7. Der Rest

- Abspielen: [Jellyfin](Jellyfin) oder [Plex](Plex)
- Wunschliste für die Familie: [Seerr](Seerr)
- Untertitel: [Bazarr](Bazarr)
- Deutsche Qualitätsprofile: [Recyclarr](Recyclarr)
- Alles auf einer Seite: [Homarr](Homarr)
