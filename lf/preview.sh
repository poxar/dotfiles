#!/bin/sh

file="$1"
w="$2"
h="$3"
x="$4"
y="$5"

image() {
  chafa -f sixels -s "${w}x${h}" --polite on -t 1 --bg "#fdf8f3" "$1"
  exit 1
}

case "$(file -Lb --mime-type -- "$file")" in
  text/*) head -n "$h" -- "$file" ;;
  image/*) image "$file" ;;
  application/json) jq . -- "$file" ;;
  application/x-tar) bsdtar tf "$file" ;;
  application/gzip) bsdtar tf "$file" ;;
  application/lzop) bsdtar tf "$file" ;;
  application/lzma) bsdtar tf "$file" ;;
  application/bzip) bsdtar tf "$file" ;;
  application/xz)   bsdtar tf "$file" ;;
  application/lz4)  bsdtar tf "$file" ;;
  application/zstd) bsdtar tf "$file" ;;
  *) echo "Binary file not previewed" ;;
esac
