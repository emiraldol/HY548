#!/bin/bash

rm -rf /usr/share/nginx/html/*
cd /usr/share/nginx/html

wget -E -k -p -nH "$URL"

nginx -g 'daemon off;'