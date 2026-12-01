#!/usr/bin/env bash

set -e

download_zip() {
  curl --fail --silent --show-error --location --output "$2" "$1"
  if ! unzip -tq "$2" > /dev/null
  then
    echo "Downloaded component is not a valid zip: $1" >&2
    exit 1
  fi
}

if [ $# != 1 ]
  then
    printf "Invalid arguments count. Should be 1\n"
    exit 1
fi

while [ $# -gt 0 ]; do
  case "$1" in
    --component_url=*)
      COMPONENT_URL="${1#*=}"
      ;;
    *)
      printf "Invalid argument $1\n"
      exit 1
  esac
  shift
done

download_zip "$COMPONENT_URL" temporary.checksum
echo $(sha256sum temporary.checksum | awk '{print $1}')
rm -rf temporary.checksum
exit 0

