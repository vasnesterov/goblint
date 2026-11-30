seq 1 2000000 >nums.txt
"$BIN" -p 8 -k nums.txt && "$BIN" -d -c nums.txt.gz | cmp - nums.txt
