# Fehlersuche

## Zuerst immer

```bash
docker compose ps
docker logs --tail 50 radarr
```

Der erste Befehl zeigt, welcher Container nicht läuft, der zweite den Grund. `radarr` durch den Namen ersetzen.

## Container erreichen sich nicht

| Prüfen | Richtig |
|---|---|
| Adresse | Containername wie `qbittorrent`, nicht `localhost` und nicht `127.0.0.1` |
| Port | [Tabelle der Ports](Alles-verbinden) |
| [Plex](Plex) | IP des Servers statt Name |

Test von Radarr aus:

```bash
docker exec radarr curl -sI http://qbittorrent:8080
```

Kommt eine Antwort mit `HTTP/1.1`, steht die Verbindung.

## Downloads werden nicht einsortiert

1. Speichert der Downloader unter `/data/torrents` oder `/data/usenet`?
2. Stimmt die Kategorie im Download-Client?
3. Gehören die Dateien dem richtigen Benutzer?

   ```bash
   id
   ls -ln data
   ```

   Die Zahlen müssen zu `PUID` und `PGID` in der `.env` passen. Sonst:

   ```bash
   sudo chown -R 1000:1000 data config
   ```

   Mit eigenen Werten für `1000:1000` und deinem `DATA_DIR` statt `data`.

## Dateien belegen doppelt Platz

Downloads und Medien müssen auf demselben Laufwerk liegen. Prüfen:

```bash
docker exec radarr stat -c "%h %n" "/data/media/movies/Film (2024)/Film.mkv"
```

Steht vorne `2` oder mehr, ist es ein Hardlink und der Platz wird nur einmal gebraucht.

## `port is already allocated`

Ein anderes Programm benutzt den Port. Welches, zeigt z. B. für 8080:

```bash
sudo ss -tlnp | grep :8080
```

## Passwort vergessen

| App | Lösung |
|---|---|
| qBittorrent | Container stoppen, in `config/qbittorrent/qBittorrent/qBittorrent.conf` die Zeile mit `Password_PBKDF2` löschen, starten. Neues Passwort steht im Log |
| Radarr, Sonarr, Lidarr, Prowlarr | `ARR_LOGIN=DisabledForLocalAddresses` in der `.env`, `docker compose up -d`, dann neues Passwort setzen |
| Homarr | `docker exec -it homarr homarr reset-password -u admin` |

## VPN

Siehe [VPN, typische Fehler](VPN#typische-fehler).

## Nichts hilft?

[Issue auf GitHub](https://github.com/zer0de-r00tSec/Ultimate-Media-Stack-pub/issues) öffnen, mit der Ausgabe von `docker compose ps` und den letzten 50 Zeilen Log. **Vorher Passwörter und API-Keys entfernen.**
