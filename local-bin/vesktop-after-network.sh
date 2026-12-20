#!/usr/bin/env bash
# loading discord mid network change pops vesktop's repair dialog
nm-online -q -t 60

# wait until addresses and routes hold still for 8s, 60s max
# (polled: router adverts make `ip monitor` chatter forever)
snapshot() { ip -br addr show scope global; ip route; ip -6 route show default | grep -o 'via [^ ]* dev [^ ]*'; }
last="" quiet=0
for _ in $(seq 60); do
    now=$(snapshot)
    if [ "$now" = "$last" ]; then quiet=$((quiet + 1)); else quiet=0 last=$now; fi
    [ "$quiet" -ge 8 ] && break
    sleep 1
done

exec /usr/bin/vesktop "$@"
