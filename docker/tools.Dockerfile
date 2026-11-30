# LLM-free Task 3 tools on top of the build/sandbox image: AFL++ (LLVM mode, with the argv-fuzzing preload) and rr.
FROM race-build
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      clang-18 llvm-18-dev lld-18 python3-dev \
    && rm -rf /var/lib/apt/lists/*
ARG AFL_TAG=v5.03c
RUN git clone -q --depth 1 --branch $AFL_TAG https://github.com/AFLplusplus/AFLplusplus /opt/aflpp \
    && cd /opt/aflpp && export LLVM_CONFIG=llvm-config-18 && make -s -j4 all && make -s install \
    && make -s -C utils/argv_fuzzing CC=clang-18 && install -m644 utils/argv_fuzzing/argvfuzz*.so /usr/local/lib/afl/ \
    && rm -rf /opt/aflpp/.git
ENV AFL_SKIP_CPUFREQ=1 AFL_NO_AFFINITY=1 AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1
# rr (chaos mode randomises thread scheduling). Recording needs perf counters: on this host
# (perf_event_paranoid=4) only a container run as root with --cap-add PERFMON --cap-add SYS_PTRACE can record.
RUN apt-get update && apt-get install -y --no-install-recommends rr && rm -rf /var/lib/apt/lists/*
