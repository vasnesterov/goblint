# search inside compressed files
mkdir d; for i in $(seq 1 40); do seq 1 2000 | sed "s/^/line $i /" | gzip >d/f$i.gz; done
"$BIN" --workers 8 -z 'line 7 1999' d >/dev/null
