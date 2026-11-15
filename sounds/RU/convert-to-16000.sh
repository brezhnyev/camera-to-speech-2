mkdir -p tmp
for f in ./*.wav; do
    [ -f "$f" ] || continue
    mkdir -p "tmp/${f%/*}" || break
    ffmpeg -nostdin -v error -n -i "$f" \
        -ar 16000 -ac 1 -c:a pcm_s16le "tmp/$f" || break
done