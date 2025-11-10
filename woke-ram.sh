#!/bin/bash
free -h
sync
echo 3 | sudo tee /proc/sys/vm/drop_caches
swapoff -a && swapon -a
sysctl -w vm.swappiness=10
sysctl -w vm.vfs_cache_pressure=50
free -h
