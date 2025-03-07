#!/bin/bash

DEVICEIP=$(ifconfig | awk '{print $2}' | grep -oE '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' | head -1)
INTIP=$(ip route | awk '{print $3}' | head -1)
EXTIP=$(curl ifconfig.me -s)
HOSTNAME=$(hostname)
DNS=$(nmcli dev show | grep -i 'IP4.DNS' | awk '{print $2}')
DHCP=$(cat /var/lib/dhcp/dhclient.leases | grep -i "dhcp-server" | awk '{print $3}' | sed 's/;//g' | head -1 )
MAC=$(ifconfig -a | grep -i "ether" | awk '{print $2}')
ISP=$(whois $(curl -s ifconfig.me) | grep -i 'descr:' | awk '{print $2,$2}' | tail +2 | head -1)
CONNECTION=$(nmcli | grep -i "connected" | head -1)
SHODANIP=$(shodan myip)

echo "Your Device IP is: $DEVICEIP"
echo "Your Internal (Private) IP is: $INTIP"
echo "Your External (Public) IP is: $EXTIP"
echo "Your Hostname is: $HOSTNAME"
echo "Your DNS is: $DNS"
echo "Your DHCP is: $DHCP"
echo "Your MAC Address is $MAC"
echo "Your ISP is: $ISP"
echo "Your Connected $CONNECTION"
echo "Here is WHOIS output:"
whois "$EXTIP"

read -p "Enter your api to look into shodan:" SHODANAPI
shodan init "$SHODANAPI"

echo "Your Shodan IP is: $SHODANIP"

echo "Start Sniff you internet."
sudo tcpdump -i eth0 >> sniff.txt
