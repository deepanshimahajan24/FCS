#!/bin/bash
# Practical 4: basic and user status commands
whoami
id; id -un; id -u; id -g; id -G
who -H; who -b
tty

sudo -l
sudo -v
# su - <username>     # switch user (interactive, run manually)

uname -a; uname -s; uname -r; uname -m
uptime; uptime -p; uptime -s
free -h; free -m
hostname; hostname -I
date; date -u; date +"%Y-%m-%d %H:%M:%S"
cal; cal -3; cal -y

man -f ls          # same as whatis ls
man -k "directory" | head
help cd
history 10
clear
# reboot           # restarts the system, run only when needed
