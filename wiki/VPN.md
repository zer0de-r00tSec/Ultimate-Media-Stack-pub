# VPN (Gluetun)

Gluetun baut die VPN-Verbindung auf. qBittorrent und SABnzbd laufen dann komplett hindurch, alle anderen Container nicht. Ohne VPN sehen andere Torrent-Nutzer deine echte IP-Adresse.

Fällt das VPN aus, haben beide Downloader kein Internet. Es rutscht also nichts an der Verschlüsselung vorbei.

## Einschalten

### 1. `vpn.env` ausfüllen

**Mit WireGuard** (Beispiel Mullvad). Die Werte stehen in der WireGuard-Datei, die dein Anbieter zum Herunterladen anbietet:

```ini
VPN_SERVICE_PROVIDER=mullvad
VPN_TYPE=wireguard
WIREGUARD_PRIVATE_KEY=wOEI9rqqbDwnN8/Bpp22sVz48T71vJ4fYmFWujulwUU=
WIREGUARD_ADDRESSES=10.64.222.21/32
SERVER_COUNTRIES=Netherlands
```

**Mit eigener `.ovpn`-Datei:** Datei nach `./config/gluetun/custom.conf` kopieren, dann:

```ini
VPN_SERVICE_PROVIDER=custom
VPN_TYPE=openvpn
OPENVPN_CUSTOM_CONFIG=/gluetun/custom.conf
OPENVPN_USER=meinbenutzer
OPENVPN_PASSWORD=meinpasswort
```

Welche Werte dein Anbieter braucht, steht im [Gluetun-Wiki](https://github.com/qdm12/gluetun-wiki/tree/main/setup/providers).

### 2. In der `.env` umschalten

```ini
COMPOSE_FILE=docker-compose.yml:docker-compose.vpn.yml
```

### 3. Starten und prüfen

```bash
docker compose up -d
docker exec qbittorrent curl -s https://ipinfo.io/ip
curl -s https://ipinfo.io/ip
```

Die beiden IPs müssen **verschieden** sein. Sind sie gleich, läuft qBittorrent nicht durch das VPN.

## Ausschalten

`COMPOSE_FILE=docker-compose.yml` in der `.env` setzen, dann `docker compose up -d --remove-orphans`.

## Portweiterleitung

Mit einem offenen Port finden dich mehr Gegenstellen, das hilft beim Teilen. Gluetun kann das direkt bei **PIA, ProtonVPN, Perfect Privacy und PrivateVPN**. Mullvad bietet es nicht mehr an.

1. In der `vpn.env`: `VPN_PORT_FORWARDING=on`
2. `docker compose up -d`
3. Port ablesen: `docker logs gluetun 2>&1 | grep -i "port forward"`
4. In qBittorrent unter *Options → Connection → Port used for incoming connections* eintragen.

Der Port kann sich nach einem Neustart ändern. Wie Gluetun ihn automatisch an qBittorrent übergibt, steht in der [Gluetun-Anleitung](https://github.com/qdm12/gluetun-wiki/blob/main/setup/advanced/vpn-port-forwarding.md).

## Typische Fehler

| Problem | Lösung |
|---|---|
| `dependency failed to start: container gluetun is unhealthy` | Das VPN verbindet nicht. `docker logs gluetun` zeigt den Grund, meist falsche Zugangsdaten |
| qBittorrent und SABnzbd starten nicht | Beide warten auf das VPN. Erst Gluetun in Ordnung bringen |
| Downloader sollen auf ein Gerät im Heimnetz zugreifen | `FIREWALL_OUTBOUND_SUBNETS=192.168.178.0/24` in die `vpn.env` |
| Mullvad mit OpenVPN geht nicht | Mullvad hat OpenVPN im Januar 2026 abgeschaltet, nimm WireGuard |
