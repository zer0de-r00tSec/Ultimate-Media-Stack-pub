# qBittorrent

Lädt Torrents. Adresse: `http://192.168.178.50:8080`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  qbittorrent:                              # Torrent-Client
    <<: *common
    image: lscr.io/linuxserver/qbittorrent:latest
    container_name: qbittorrent
    environment:
      <<: *env
      WEBUI_PORT: 8080
      TORRENTING_PORT: 6881
    volumes:
      - ./config/qbittorrent:/config
      - ./scripts/qbittorrent-init.sh:/custom-cont-init.d/qbittorrent-init.sh:ro  # Speicherort unter /data
      - ${DATA_DIR:-./data}:/data
    ports:
      - 8080:8080
      - 6881:6881
      - 6881:6881/udp
```

Mit [VPN](VPN) läuft qBittorrent durch Gluetun, die Adresse bleibt gleich.

## Erster Start

1. Vorläufiges Passwort anzeigen:

   ```bash
   docker logs qbittorrent 2>&1 | grep -i password
   ```

2. Anmelden mit Benutzer `admin` und diesem Passwort.
3. Zahnrad (*Options*) → *WebUI* → *Authentication*: eigenes Passwort setzen, z. B. `MeinSicheresPasswort!`, unten *Save*. Ohne diesen Schritt gibt es bei jedem Start ein neues.

## Einstellungen

Unter *Options*:

| Reiter | Einstellung | Wert |
|---|---|---|
| Downloads | Default Save Path | `/data/torrents/` (schon gesetzt) |
| Downloads | Keep incomplete torrents in | `/data/torrents/incomplete/` (schon gesetzt, bei Bedarf anhaken) |
| Connection | Port used for incoming connections | `6881` ohne VPN, sonst der [weitergeleitete Port](VPN#portweiterleitung) |
| Speed | Global Rate Limits, Upload | etwa 80 % deiner Upload-Leitung, damit das Internet flüssig bleibt |
| BitTorrent | Seeding Limits | nach deinem Geschmack und den Regeln deines Trackers |

Ohne VPN hilft eine Freigabe von Port 6881 (TCP und UDP) im Router, mehr Gegenstellen zu finden. Gib **nur** diesen Port frei, nie 8080.

## Verbinden

In [Radarr](Radarr), [Sonarr](Sonarr) und [Lidarr](Lidarr) unter *Settings → Download Clients*: Host `qbittorrent`, Port `8080`, Benutzer `admin`, dein Passwort. Die Kategorien legen die Apps selbst an.

## Typische Fehler

| Problem | Lösung |
|---|---|
| Passwort falsch | Container wurde neu gestartet, im Log steht ein neues. Danach gleich ein eigenes setzen |
| Zu oft falsch angemeldet, gesperrt | `docker restart qbittorrent` |
| Torrents bleiben bei `Stalled` | Keine Gegenstellen oder VPN gestört. `docker logs gluetun` prüfen |
| Downloads sind nach einem Update weg | Speicherort lag nicht unter `/data`. Alle Pfade müssen mit `/data/` beginnen |
