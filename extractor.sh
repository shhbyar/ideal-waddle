#!/bin/sh

# CURRENT_DIR=`dirname "$BASH_SOURCE"`
# COVERS_DIR="$CURRENT_DIR/.cover"

status=""
file_path=""

args=("$@")
i=0
while [ $i -lt $# ]
do
  key="${args[$i]}"
  i=$((i+1))
  val="${args[$i]}"
  case "$key" in
    status) status="$val" ;;
    file) file_path="$val" ;;
  esac
  i=$((i+1))
done

rm /tmp/cover_file.jpg 2>/dev/null
rm /tmp/cover_file.png 2>/dev/null

if [ "$status" = "playing" ]
then
  ffmpeg -y -i "${file_path}" -an -vcodec copy "/tmp/cover_file.jpg" 2>/dev/null
  if [ ! -s "/tmp/cover_file.jpg" ]
  then
    rm -f "/tmp/cover_file.jpg"
    ffmpeg -y -i "${file_path}" -an "/tmp/cover_file.png" 2>/dev/null
  fi
  if [ ! -s "/tmp/cover_file.jpg" ] && [ ! -s "/tmp/cover_file.png" ]
  then
    file_dir=$(dirname "${file_path}")
    cp "${file_dir}/cover.jpg" "/tmp/cover_file.jpg" 2>/dev/null || \
    cp "${file_dir}/cover.png" "/tmp/cover_file.png" 2>/dev/null || \
    cp "${file_dir}/folder.jpg" "/tmp/cover_file.jpg" 2>/dev/null || \
    cp "${file_dir}/folder.png" "/tmp/cover_file.png" 2>/dev/null
  fi
fi