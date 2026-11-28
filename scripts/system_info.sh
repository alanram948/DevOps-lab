#!/bin/bash

HOSTNAME=$(hostname)
OS=$(grep PRETTY_NAME /etc/os-release|cut -d = -f2|tr -d '"')
KERNEL=$(uname -x)
UPTIME=$(uptime -p)
CPUNAME=$(lscpu|grep "Nombre del modelo"|cut -d: -f2)
CPUS=$(lscpu|grep "^CPU(s)"|cut -d: -f2)
RAM=$(free -h | awk '/^Mem:/ {print "TOTAL:", $2, "USADA:", $3}')
DISK=$(df -h / | awk 'NR==2 {print "Total", $2, "Usado", $3,"Disponible", $4, "Uso", $5}')
PROCESSES=$(ps aux --sort=-%cpu | awk 'NR==1 || NR<=6 {print $1, $3"%",$11}')
SERVICES=$(systemctl --type=service --state=running | grep "loaded active running" | wc -l)
NETWORK=$(ip -br addr)
PORTS=$(ss -tln)
echo "===================="
echo "SYSTEM INFORMATION"
echo "===================="
echo "hostname: $HOSTNAME"
echo "Os: $OS"
echo "Kernel: $KERNEL"
echo "Uptime:$UPTIME"
echo
echo "---HARDWARE---"
echo "Cpu name: $CPUNAME"
echo "Cpus:$CPUS" 
echo "Ram: $RAM"
echo "Disk: $DISK"
echo
echo "---PROCESSES---"
echo "$PROCESSES"
echo
echo "SERVICES"
echo "$SERVICES"
echo
echo "---NETWORK---"
echo "$NETWORK"
echo
echo "---LISTENING PORTS"
echo "$PORTS"
