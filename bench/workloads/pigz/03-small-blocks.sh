seq 1 1500000 >nums.txt
"$BIN" -p 8 -b 32 -9 -c nums.txt >out.gz && "$BIN" -l out.gz >/dev/null
