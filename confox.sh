#!/usr/bin/env bash

: "${UTSA_VPN_ADDR:="vpn.utsa.edu"}"
: "${FOX_IPS="10.100.240.201,10.100.240.202,10.100.240.203,10.100.240.204"}"
: "${TIMEOUT:=3}"

usage() {
  echo "Usage: confox [options]"
  echo "Connect to utsa fox servers"
  echo ""
  echo "Options:"
  echo "  -h                  Print this message then exit"
  echo "  -u <FOX_USER>       Define the username to use when connecting to the servers"
  echo "  -a <UTSA_VPN_ADDR>  Define the ip or url to use when connecting with openconnect (default vpn.utsa.edu)"
  echo "  -s <FOX_IPS>        Define the ips to use for fox servers (comma separated)"
  echo "  -t <TIMEOUT>        Define the timeout for server ping checks (default: 3)"
  echo ""
  echo "Environment variables:"
  echo "  FOX_USER            Default user to use for authentication"
  echo "  UTSA_VPN_ADDR       Default vpn address to use when authenticating with openconnect"
  echo "  FOX_IPS             Default server ips to use with ssh"
  echo "  TIMEOUT             Default timeout for server ping checks"
}

while getopts ":hu:a:s:t:" opt; do
  case ${opt} in
  h)
    usage
    exit 0
    ;;
  u)
    FOX_USER="${OPTARG}"
    ;;
  a)
    UTSA_VPN_ADDR="${OPTARG}"
    ;;
  s)
    IFS=',' read -r -a FOX_IPS <<<"${OPTARG}"
    ;;
  t)
    TIMEOUT="${OPTARG}"
    ;;
  \?)
    echo "Invalid option: -${OPTARG}" >&2
    usage
    exit 1
    ;;
  esac
done

if [ -z "$FOX_USER" ]; then
  echo "FOX_USER not defined!" >&2
  usage
  exit 1
fi

if ! grep -q "tun" /proc/net/dev; then
  echo "Connecting to $UTSA_VPN_ADDR using openconnect"
  gp-saml-gui -q --allow-insecure-crypto -S $UTSA_VPN_ADDR -- --background
else
  echo "VPN already connected!"
fi

if ! grep -q "tun" /proc/net/dev; then
  echo "Unable to connect to vpn!" >&2
  exit 1
fi

FOX_SERVER=""

IFS=","
for SERVER in $FOX_IPS; do
  echo "trying $SERVER ..."
  if timeout "$TIMEOUT" bash -c "true < /dev/tcp/$SERVER/22" 2>/dev/null; then
    echo "SUCCESS!"
    FOX_SERVER="$SERVER"
    unset SERVER
    break
  fi
  echo "FAILED"
done

if [ -z "$FOX_SERVER" ]; then
  echo "No fox server could be contacted!" >&2
  exit 1
fi

ssh $FOX_USER@$FOX_SERVER
