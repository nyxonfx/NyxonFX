#!/bin/sh
# Starts the core. The data folder is the volume /var/lib/nyxonfx.
# The first start opens the panel and the proxy to the network
# (nyxonfx-core -setup-server) and prints the logins.
set -eu

data=/var/lib/nyxonfx
mkdir -p "$data"
if [ ! -f "$data/config.json" ]; then
  nyxonfx-core -data-dir "$data" -setup-server=-
fi
exec nyxonfx-core -plain -data-dir "$data"
