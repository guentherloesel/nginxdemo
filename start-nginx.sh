#!/bin/sh
set -eu

exec nginx -g 'daemon off;' -c /opt/k8s-demo/nginx.main.conf