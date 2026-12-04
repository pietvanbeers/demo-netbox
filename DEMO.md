# demo-netbox

Private demo-kopie van [netbox-community/netbox-docker](https://github.com/netbox-community/netbox-docker),
branch `release` (netbox-docker 5.1.2 / NetBox 4.7). Upstream-history is behouden; de aanpassingen staan
in de branch `demo`.

## Starten

```sh
./setup.sh          # eerste keer: maakt .env met secrets, start, maakt admin
docker compose stop # pauzeren (data blijft)
docker compose up -d
docker compose down -v  # alles weg, incl. data
```

- https://netbox.netbox-docker.orb.local (OrbStack) of http://localhost:8000
- Login: `admin` / `admin` (demo, alleen op localhost)

## Verschillen met upstream

| Bestand | Waarom |
|---|---|
| `docker-compose.demo.yml` | Poort alleen op localhost, census-telemetrie uit, secrets uit `.env` i.p.v. de publieke voorbeeldwaarden in `env/*.env` |
| `.env.example` | Laadt de demo-laag via `COMPOSE_FILE`; secrets leeg |
| `setup.sh` | Genereert `.env`, start de stack, maakt `admin`/`admin` |
| `.gitignore` | `.env` expliciet uitgesloten |

`.env` staat niet in git (upstream `.gitignore`).

## Upstream bijwerken

```sh
git fetch upstream && git rebase upstream/release
```
