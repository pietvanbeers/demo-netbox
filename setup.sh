#!/usr/bin/env bash
# Demo-setup: maakt .env met willekeurige secrets (eenmalig), start de stack en maakt user admin/admin.
set -euo pipefail
cd "$(dirname "$0")"
rnd() { openssl rand -base64 48 | tr -dc 'A-Za-z0-9' | head -c "${1:-32}"; }

if [[ ! -f .env ]]; then
  sed -e "s/^NETBOX_SECRET_KEY=.*/NETBOX_SECRET_KEY=$(rnd 60)/" \
      -e "s/^NETBOX_DB_PASSWORD=.*/NETBOX_DB_PASSWORD=$(rnd)/" \
      -e "s/^NETBOX_REDIS_PASSWORD=.*/NETBOX_REDIS_PASSWORD=$(rnd)/" \
      -e "s/^NETBOX_REDIS_CACHE_PASSWORD=.*/NETBOX_REDIS_CACHE_PASSWORD=$(rnd)/" \
      .env.example > .env
  chmod 600 .env
  echo ".env aangemaakt"
fi
set -a; . ./.env; set +a

docker compose up -d --wait --wait-timeout 600
docker compose exec -T netbox /opt/netbox/netbox/manage.py shell -c "
from django.contrib.auth import get_user_model
U = get_user_model()
if not U.objects.filter(username='admin').exists():
    U.objects.create_superuser('admin', 'admin@example.invalid', 'admin')
    print('admin aangemaakt')
" 2>/dev/null | grep -v '^🧬' || true
echo "NetBox: https://netbox.netbox-docker.orb.local  of  http://localhost:8000  (admin / admin)"
