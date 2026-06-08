#!/bin/sh
# Strip extended attributes that break iOS codesigning (com.apple.provenance, etc.).
export COPYFILE_DISABLE=1

strip_path() {
  if [ -e "$1" ]; then
    /usr/bin/xattr -cr "$1" 2>/dev/null || true
  fi
}

recopy_without_xattrs() {
  SRC="$1"
  if [ ! -e "$SRC" ]; then
    return
  fi
  DST="${SRC}.nostxattr"
  /bin/rm -rf "$DST"
  /bin/cp -R -X "$SRC" "$DST"
  /bin/rm -rf "$SRC"
  /bin/mv "$DST" "$SRC"
}

strip_and_sign_framework() {
  FW="$1"
  if [ ! -e "$FW" ]; then
    return
  fi
  recopy_without_xattrs "$FW"
  BIN="$FW/$(basename "$FW" .framework)"
  if [ -f "$BIN" ]; then
    /usr/bin/codesign --force --sign - "$BIN" 2>/dev/null || true
  fi
}

strip_all_frameworks_in() {
  DIR="$1"
  if [ ! -d "$DIR" ]; then
    return
  fi
  for FW in "$DIR"/*.framework; do
    if [ -e "$FW" ]; then
      strip_and_sign_framework "$FW"
    fi
  done
}

case "$1" in
  pre)
    if [ -n "$FLUTTER_APPLICATION_PATH" ]; then
      strip_path "$FLUTTER_APPLICATION_PATH/build"
      strip_path "$FLUTTER_APPLICATION_PATH/ios"
      strip_path "$FLUTTER_APPLICATION_PATH/lib"
      strip_path "$FLUTTER_APPLICATION_PATH/.dart_tool"
    fi
    if [ -n "$FLUTTER_ROOT" ]; then
      strip_path "$FLUTTER_ROOT/bin/cache/artifacts/engine"
    fi
    ;;
  post)
    if [ -n "$FLUTTER_APPLICATION_PATH" ]; then
      IOS_BUILD="${FLUTTER_APPLICATION_PATH}/build/ios/${CONFIGURATION}${EFFECTIVE_PLATFORM_NAME}"
      strip_and_sign_framework "${IOS_BUILD}/Flutter.framework"
      strip_and_sign_framework "${IOS_BUILD}/App.framework"
    fi
    ;;
  embed)
    strip_path "${PODS_ROOT}"
    strip_path "${PODS_XCFRAMEWORKS_BUILD_DIR}"
    strip_path "${BUILT_PRODUCTS_DIR}"
    strip_all_frameworks_in "${PODS_XCFRAMEWORKS_BUILD_DIR}/AmplitudeCore"
    if [ -n "$FLUTTER_APPLICATION_PATH" ]; then
      IOS_BUILD="${FLUTTER_APPLICATION_PATH}/build/ios/${CONFIGURATION}${EFFECTIVE_PLATFORM_NAME}"
      strip_all_frameworks_in "$IOS_BUILD"
    fi
    ;;
  final)
    APP="${TARGET_BUILD_DIR}/${WRAPPER_NAME}"
    strip_path "$APP"
    strip_all_frameworks_in "${APP}/Frameworks"
    ;;
  *)
    strip_path "${TARGET_BUILD_DIR}/${WRAPPER_NAME}"
    ;;
esac
