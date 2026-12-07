#!/bin/bash
for p in fork_demo exec_demo wait_demo; do
    gcc -Wall $p.c -o $p && echo "=== $p ===" && ./$p
    sleep 1
done
