#!/usr/bin/env sh
set -eu

FONT_PATH="${FONT_PATH:-assets/fonts}"
ICON_PATH="${ICON_PATH:-assets/icons}"
DEFAULT_ICONS="check-circle file-text users arrow-right"
DEFAULT_LUCIDE_VERSION="1.17.0"

usage() {
  cat <<'EOF'
Usage:
  tools/assets.sh fonts [biz-udpgothic|m-plus-1p|noto-cjk]
  tools/assets.sh icons [icon ...]
  tools/assets.sh all [font-family] [icon ...]

Options:
  --lucide-version VERSION  Use a specific lucide-static version for icons.

Examples:
  tools/assets.sh fonts
  tools/assets.sh fonts m-plus-1p
  tools/assets.sh fonts noto-cjk
  tools/assets.sh icons check-circle target users
  tools/assets.sh icons --lucide-version 1.17.0 check-circle
  tools/assets.sh all biz-udpgothic check-circle users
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
  font_family="${1:-biz-udpgothic}"

  case "$font_family" in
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
      printf 'Unknown font family: %s\n' "$font_family" >&2
      usage >&2
      exit 2
      ;;
  esac
  printf 'font family for slides/theme.typ: "%s"\n' "$family"
}

icons() {
  lucide_version="$DEFAULT_LUCIDE_VERSION"
  if [ "${1:-}" = "--lucide-version" ]; then
    if [ -z "${2:-}" ]; then
      printf 'Missing value for --lucide-version\n' >&2
      exit 2
    fi
    lucide_version="$2"
    shift 2
  fi

  if [ "$#" -eq 0 ]; then
    set -- $DEFAULT_ICONS
  fi

  base="https://cdn.jsdelivr.net/npm/lucide-static@$lucide_version"
  mkdir -p "$ICON_PATH"
  download "$ICON_PATH/LICENSE" "$base/LICENSE"
  for icon in "$@"; do
    download "$ICON_PATH/$icon.svg" "$base/icons/$icon.svg"
  done
}

case "${1:-}" in
  fonts)
    shift
    fonts "${1:-}"
    ;;
  icons)
    shift
    icons "$@"
    ;;
  all)
    shift
    font_family="${1:-biz-udpgothic}"
    if [ "$#" -gt 0 ]; then
      shift
    fi
    fonts "$font_family"
    icons "$@"
    ;;
  -h|--help|help|"") usage ;;
  *)
    printf 'Unknown command: %s\n' "$1" >&2
    usage >&2
    exit 2
    ;;
esac
