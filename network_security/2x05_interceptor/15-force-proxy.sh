#!/bin/bash
# 1-2. Clients VPN : web direct interdit (forward), en tête de chaîne
nft insert rule inet filter forward ip saddr 10.200.0.0/24 oif "eth0" tcp dport { 80, 443 } drop
# 3. Squid (la VM elle-même) peut sortir sur le web
nft add rule inet filter output oif "eth0" tcp dport { 80, 443 } accept
