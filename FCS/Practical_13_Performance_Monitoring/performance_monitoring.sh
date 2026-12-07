#!/bin/bash
# Practical 13: system performance monitoring
top -b -n 1 | head -20          # interactive: run "top" and press q to quit

sudo apt update
sudo apt install -y htop sysstat
# htop                          # interactive, press F10 to exit

vmstat
vmstat 2 5                      # every 2 seconds, 5 samples
iostat
iostat 2 3
free -h
