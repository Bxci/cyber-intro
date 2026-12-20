# Intro to Cyber — Network Recon Script

A Bash script from my first cybersecurity module that prints a full picture of your own machine's network setup, then looks your public IP up on Shodan and starts a packet capture.

## What it does

- Shows your device IP, internal (private) IP, and external (public) IP
- Prints hostname, DNS server, DHCP server, and MAC address
- Identifies your ISP and current connection
- Runs a WHOIS lookup on your public IP
- Initializes the Shodan CLI with your API key and shows your Shodan-visible IP
- Starts `tcpdump` on `eth0`, saving the capture to `sniff.txt`

## How to run

```bash
chmod +x XE101.S8.TMagen773632.sh
sudo ./XE101.S8.TMagen773632.sh
```

You will be asked for your Shodan API key. Stop the packet capture with Ctrl+C.

## Requirements

- Linux with Bash, `ifconfig`, `ip`, `nmcli`, `whois`, `curl`, `tcpdump`
- The Shodan CLI (`pip install shodan`) and a Shodan API key
- Root/sudo for `tcpdump`

## Notes

A first-module exercise in understanding what your own machine reveals on a network before learning to look at anyone else's.
