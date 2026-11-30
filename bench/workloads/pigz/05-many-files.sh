mkdir d; for i in $(seq 1 30); do seq 1 60000 >d/f$i; done
"$BIN" -p 8 -r d && "$BIN" -d -r d
