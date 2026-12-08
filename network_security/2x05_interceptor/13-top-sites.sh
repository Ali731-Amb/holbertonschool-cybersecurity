#!/bin/bash
awk '{ print $7 }' /var/log/squid/access.log \
  | sed -E 's|^.*://||; s|[/:].*||' \
  | sort | uniq -c | sort -nr | head -n 10
