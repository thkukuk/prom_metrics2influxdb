#!/bin/sh -eu

VERBOSE=""
DEBUG=${DEBUG:-"0"}

if [ "${DEBUG}" = "1" ]; then
    set -x
    VERBOSE="-v"
fi

export PATH=/usr/local/bin:/usr/sbin:/sbin:"${PATH}"

#
# Main
#

# if command starts with an option, prepend prom_metrics2influxdb
if [ "${1:0:1}" = '-' ]; then
     set -- prom_metrics2influxdb "$@"
fi

exec "$@" $VERBOSE
