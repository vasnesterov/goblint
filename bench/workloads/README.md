# Workloads

Small test scripts for the four real programs. `bench/tsan_truth.py` runs each of them under ThreadSanitizer to
collect a first set of races that certainly exist. They are ordinary uses of each program, written for this
project; they are not part of any system under test. Each script follows the test-script contract in
`lib/tsan.py` ($BIN, an empty working directory, no network).
