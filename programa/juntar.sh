#!/usr/bin/env bash
# Junta as cenas na ordem pedida, com a voz de cada uma se existir (voz-1, voz-2...).
# Uso, dentro da máquina:  bash /workspace/juntar.sh cena1_1 cena2_2
set -euo pipefail
V=${VIDEOS:-/workspace/videos}; Z=${VOZ:-/workspace/voz}; T=$(mktemp -d)
[ $# -gt 0 ] || { echo "Diga as cenas. Exemplo: bash juntar.sh cena1_1 cena2_2"; exit 1; }
n=0
for c in "$@"; do
  f="$V/${c%.mp4}.mp4"; [ -s "$f" ] || { echo "PAROU: não achei $f"; exit 1; }
  n=$((n+1)); num=$(echo "$c" | sed -E 's/^[^0-9]*([0-9]+).*/\1/'); voz=$(ls "$Z"/voz-"$num".* 2>/dev/null | head -1 || true)
  dv=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$f")
  if [ -n "$voz" ]; then
    da=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$voz")
    awk "BEGIN{exit !($da>$dv+0.05)}" && echo "AVISO: a voz $num tem ${da}s e a cena tem ${dv}s. O fim da fala será cortado: encurte a frase."
    ent=(-i "$voz")
  else ent=(-f lavfi -i anullsrc=r=48000:cl=stereo); fi
  ffmpeg -y -v error -i "$f" "${ent[@]}" -map 0:v -map 1:a -af "aresample=48000,apad" -ac 2 -t "$dv" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30" -c:v libx264 -crf 17 -preset medium -pix_fmt yuv420p -c:a aac -b:a 192k "$T/$n.mp4" < /dev/null
  echo "file '$T/$n.mp4'" >> "$T/lista.txt"
done
ffmpeg -y -v error -f concat -safe 0 -i "$T/lista.txt" -c copy -movflags +faststart "$V/final.mp4" < /dev/null
echo "Pronto: $V/final.mp4 ($(ffprobe -v error -show_entries format=duration -of csv=p=0 "$V/final.mp4") s)"
