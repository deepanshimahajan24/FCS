#!/bin/bash
# Practical 1(b) and 1(c): GCC basics and Makefile automation
gcc --version
sudo apt update && sudo apt install -y build-essential   # only if gcc is missing

# 1(b) Compilation stages
gcc -E hello.c -o hello.i        # preprocessing
gcc -S hello.c -o hello.s        # compilation to assembly
gcc -c hello.c -o hello.o        # assembly to object code
gcc hello.o -o hello             # linking
gcc -Wall hello.c -o hello       # one-step build with warnings
./hello; echo "Exit code: $?"

# 1(c) Makefile build, timestamps and clean
make
ls -l --time-style=full-iso
./test.exe
touch add.c && make              # only add.o and test.exe are rebuilt
make clean
