#!/bin/bash
# Author: Ashwin Baghel
# System Information Report - Linux (WSL / Ubuntu)
echo "======================================"
echo "System Information Report"
echo "Name: Ashwin Baghel"
echo "Roll Number: 2601010049"
echo "Date: $(date)"
echo "======================================"
echo ""
echo "CPU Information:"
echo "CPU Model: $(lscpu | grep 'Model name' | sed 's/Model name:[ ]*//')"
echo "CPU Cores: $(nproc)"
echo ""
echo "Memory Information:"
free -h
echo ""
echo "Top 3 Processes by CPU:"
ps -Ao pid,comm,%cpu --sort=-%cpu | head -4
echo ""
echo "Report generated successfully."
