#!/usr/bin/env sh
set -eu

FONT_FAMILY="${FONT_FAMILY:-biz-udpgothic}"
FONT_PATH="${FONT_PATH:-assets/fonts}"
ICON_PATH="${ICON_PATH:-assets/icons}"
LUCIDE_VERSION="${LUCIDE_VERSION:-1.17.0}"
ICONS="${ICONS:-check-circle file-text users arrow-right}"

usage() {
  cat <<'EOF'
Usage:
  tools/assets.sh fonts
  tools/assets.sh icons
  tools/assets.sh all

Options:
  FONT_FAMILY=biz-udpgothic | m-plus-1p | noto-cjk
  ICONS="check-circle file-text users"
  LUCIDE_VERSION=1.17.0

Examples:
  tools/assets.sh fonts
  FONT_FAMILY=m-plus-1p tools/assets.sh fonts
  FONT_FAMILY=noto-cjk tools/assets.sh fonts
  ICONS="check-circle target users" tools/assets.sh icons
EOF
}

download() {
  dest="$1"
  url="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$dest" ]; then
    printf 'exists %s\n' "$dest"
  else
    printf 'fetch  %s\n' "$dest"
    curl -fL -o "$dest" "$url"
  fi
}

fonts() {
  case "$FONT_FAMILY" in
    biz-udpgothic)
      family="BIZ UDPGothic"
      base="https://github.com/googlefonts/morisawa-biz-ud-gothic/raw/main/fonts/ttf"
      download "$FONT_PATH/BIZUDPGothic-Regular.ttf" "$base/BIZUDPGothic-Regular.ttf"
      download "$FONT_PATH/BIZUDPGothic-Bold.ttf" "$base/BIZUDPGothic-Bold.ttf"
      ;;
    m-plus-1p)
      family="M PLUS 1p"
      base="https://github.com/google/fonts/raw/main/ofl/mplus1p"
      download "$FONT_PATH/MPLUS1p-Regular.ttf" "$base/MPLUS1p-Regular.ttf"
      download "$FONT_PATH/MPLUS1p-Bold.ttf" "$base/MPLUS1p-Bold.ttf"
      ;;
    noto-cjk)
      family="Noto Sans CJK JP"
      base="https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/OTF/Japanese"
      download "$FONT_PATH/NotoSansCJKjp-Regular.otf" "$base/NotoSansCJKjp-Regular.otf"
      download "$FONT_PATH/NotoSansCJKjp-Bold.otf" "$base/NotoSansCJKjp-Bold.otf"
      ;;
    *)
      printf 'Unknown FONT_FAMILY: %s\n' "$FONT_FAMILY" >&2
      usage >&2
      exit 2
      ;;
  esac
  printf 'font family for slides/theme.typ: "%s"\n' "$family"
}

icons() {
  base="https://cdn.jsdelivr.net/npm/lucide-static@$LUCIDE_VERSION"
  mkdir -p "$ICON_PATH"
  download "$ICON_PATH/LICENSE" "$base/LICENSE"
  for icon in $ICONS; do
    download "$ICON_PATH/$icon.svg" "$base/icons/$icon.svg"
  done
}

case "${1:-}" in
  fonts) fonts ;;
  icons) icons ;;
  all) fonts; icons ;;
  -h|--help|help|"") usage ;;
  *)
    printf 'Unknown command: %s\n' "$1" >&2
    usage >&2
    exit 2
    ;;
esac
