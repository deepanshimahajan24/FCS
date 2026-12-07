#!/bin/bash
# Practical 3: pwd, cd, mkdir, rmdir and their options
pwd
mkdir -pv ~/dir_lab/real_dir
ln -sfn ~/dir_lab/real_dir ~/dir_lab/link_dir
cd ~/dir_lab/link_dir
pwd -L        # logical path (through the symlink)
pwd -P        # physical path (symlink resolved)

cd ..; pwd
cd -          # back to previous directory
cd ~          # home

mkdir -pm 755 app/build/logs/2026
ls -ld app/build/logs/2026
mkdir -pv grandparent/parent/nested
rmdir -pv grandparent/parent/nested   # removes the empty chain

rm -r ~/app ~/dir_lab
