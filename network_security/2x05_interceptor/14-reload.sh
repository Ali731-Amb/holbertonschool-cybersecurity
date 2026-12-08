#!/bin/bash
if squid -k parse; then 
	squid -k reconfigure 
else 
	echo "config invalide, rechargement annulé" >&2
	exit 1 
fi

