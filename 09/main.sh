#!/bin/bash

function scrape_cpu {
    echo "# HELP cpu_used The total CPU used" > metrics.html
    echo "# TYPE cpu_used gauge" >> metrics.html	
    echo "cpu_used $(ps -eo pcpu | awk '{s+=$1} END {print s}')" >> metrics.html
}

function scrape_free_hd_space {
    echo "# HELP disk_free_space_bytes The total amount of free space in root directory in bytes" >> metrics.html
    echo "# TYPE disk_free_space_bytes gauge" >> metrics.html
    echo "disk_free_space_bytes $(df -B1 / | awk 'NR==2{print $4}')" >> metrics.html
}

function scrape_free_mem {
    echo "# HELP memory_free_bytes The free RAM left in bytes" >> metrics.html
    echo "# TYPE memory_free_bytes gauge" >> metrics.html
    echo "memory_free_bytes $(free -b | awk 'NR==2{print $4}')" >> metrics.html
}

if [ $# != 0 ]; then
	echo "Script takes no arguments"
	exit 1
else
	while true; do
		scrape_cpu
		scrape_free_hd_space
		scrape_free_mem
		sleep 30;
	done
fi
