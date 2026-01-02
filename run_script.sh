#!/bin/sh

# Missing arguments
if [ -z "$1" ]; then
  echo "Missing arguments: [staging|prod]"
  exit 128
fi

# Invalid arguments
case "$1" in
"staging") echo "Running staging"
;;
"prod") echo "Running prod"
;;
*)
  echo "Invalid arguments [staging|prod]"
  exit 1
;;
esac

eval "flutter run --flavor $1 --dart-define ENV=$1 | grep -v -e \"E/FrameEvents\" -e \"E/Camera-JNI\""