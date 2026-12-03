#!/bin/bash
mkdir -p /etc/squid/ssl_cert
[ -f /etc/squid/ssl_cert/myCA.pem ] || openssl req -new -newkey rsa:2048 -days 365 -nodes -x509 -keyout /etc/squid/ssl_cert/myCA.pem -out /etc/squid/ssl_cert/myCA.pem -subj "/CN=ACME Squid CA"
chown proxy:proxy /etc/squid/ssl_cert/myCA.pem
chmod 600 /etc/squid/ssl_cert/myCA.pem
[ -d /var/spool/squid/ssl_db ] || /usr/lib/squid/security_file_certgen -c -s /var/spool/squid/ssl_db -M 4MB
chown -R proxy:proxy /var/spool/squid/ssl_db
