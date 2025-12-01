#!/bin/bash -eu

if [ "$1" = "sh" ] || [ "$1" = "bash" ]; then
  shift
  exec /bin/bash "$@"
elif [ "$1" = "vial" ]; then
  shift
  cd /vial-qmk
  exec make "$@"
else
  exec qmk "$@"
fi