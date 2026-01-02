#!/bin/sh

# Check arguments
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 [android|ios] [staging|prod]"
  exit 128
fi

PLATFORM=$1
ENV=$2

# Validate environment
case "$ENV" in
  "staging") echo "Environment: staging" ;;
  "prod") echo "Environment: prod" ;;
  *)
    echo "Invalid environment. Use [staging|prod]"
    exit 1
  ;;
esac

# Validate platform
case "$PLATFORM" in
  "android") echo "Platform: android" ;;
  "ios") echo "Platform: ios" ;;
  *)
    echo "Invalid platform. Use [android|ios]"
    exit 1
  ;;
esac

# Common build steps
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs

# Platform-specific build
if [ "$PLATFORM" = "android" ]; then
  flutter build apk --release --flavor "$ENV" --dart-define ENV="$ENV"
elif [ "$PLATFORM" = "ios" ]; then
  cd ios
  pod install
  cd ..
  flutter build ipa --release --flavor "$ENV" --dart-define ENV="$ENV"
fi
