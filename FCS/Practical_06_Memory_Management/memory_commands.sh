#!/bin/bash
# Practical 6: system-wide memory commands
free -h
free -m
free -t
vmstat 1 3
# While rss_vs_virt is waiting for ENTER, in another terminal:
#   ps -o pid,vsz,rss,cmd -p <PID>
#   cat /proc/<PID>/maps
#   pmap -x <PID>
# strace -e trace=brk,mmap,munmap ./malloc_threshold
