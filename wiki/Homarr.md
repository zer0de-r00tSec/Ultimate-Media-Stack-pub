# Homarr

Dashboard: alle Apps auf einer Seite, Container starten und stoppen. Adresse: `http://192.168.178.50:7575`

## Compose-Block

So steht der Container in der `docker-compose.yml` (Labels fürs Dashboard weggelassen). `*common` und `*env` stehen oben in derselben Datei und enthalten Neustart, Netzwerk, Benutzer und Zeitzone.

```yaml
  homarr:                                   # Dashboard: Status, Start/Stop, Links
    <<: *common
    image: ghcr.io/homarr-labs/homarr:v2
    container_name: homarr
    environment:
      <<: *env
      SECRET_ENCRYPTION_KEY: ${HOMARR_SECRET:-}   # legt setup.sh an, danach nie ändern
      DOCKER_HOSTNAMES: socket-proxy
      DOCKER_PORTS: 2375
    volumes:
      - ./config/homarr:/appdata
    ports:
      - 7575:7575
    networks:
      - media
      - socket
    depends_on:
      - socket-proxy
```

Homarr spricht nicht direkt mit Docker, sondern über den Filter `socket-proxy`. Der erlaubt nur Ansehen, Logs, Start, Stop und Neustart.

## Erster Start

1. `http://192.168.178.50:7575` öffnen. Nimm die IP, nicht `localhost`, sonst stimmen die vorgeschlagenen Adressen nicht.
2. *Get started*, dann Admin anlegen: Benutzer `admin`, starkes Passwort.
3. **Essentials:** Sprache und Farbschema wählen.
4. **Discover:** Bei *Docker* muss *Available* stehen.
5. **Connect:** Homarr zeigt alle laufenden Apps, sie sind schon angehakt.
   - Oben die Adresse mit *This looks right* bestätigen.
   - Unten bei jeder App den API-Key eintragen und *Test connection* drücken.
   - Bei **SABnzbd** die Adresse von Port `8080` auf `8085` ändern.
   - Apps ohne Key lässt Homarr mit *Skip unfinished connections* weg. Sie lassen sich später hinzufügen.
6. **Board**, **Extend** und **Review** durchklicken, am Ende *Build my board*.

## Wo steht welcher Key?

| App | Fundort |
|---|---|
| Radarr, Sonarr, Lidarr, Prowlarr | *Settings → General → API Key* |
| Bazarr | *Settings → Application → General → API Key* |
| SABnzbd | *Config → General → API Key* |
| Seerr | *Settings → General → API Key* |

## Container starten und stoppen

*Manage → Tools → Docker*, Container anhaken, *Start*, *Stop* oder *Restart* wählen. *Remove* wird angezeigt, ist aber absichtlich gesperrt.

Stoppe nicht `homarr` oder `socket-proxy` von dort aus, sonst verlierst du die Steuerung. Rettung: `docker compose up -d`.

## Login der *arr-Apps

Radarr, Sonarr, Prowlarr und Lidarr fragen im Heimnetz nicht nach einem Passwort. Jeder in deinem Netz kann sie öffnen. Mit Login:

1. In jeder App unter *Settings → General → Security* Benutzer und Passwort eintragen.
2. In der `.env`: `ARR_LOGIN=Enabled`
3. `docker compose up -d`

## Typische Fehler

| Problem | Lösung |
|---|---|
| Container startet nicht, Log nennt `SECRET_ENCRYPTION_KEY` | `./setup.sh` starten, dann `docker compose up -d` |
| Verbindungstest schlägt fehl | In der Adresse steht `localhost`. Nimm die IP des Servers |
| Links führen ins Leere | `SERVER_HOST` in der `.env` prüfen. Schon angelegte Apps änderst du in Homarr unter *Manage → Apps* |
| API-Keys nach Änderung an der `.env` weg | `HOMARR_SECRET` wurde geändert. Alten Wert zurücksetzen |
