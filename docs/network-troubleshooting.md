# Network and DNS Troubleshooting

## 1. Network Interfaces

- eth0: VirtualBox NAT interface.
- eth1: Host-only interface.
- Host-only IP: 192.168.56.20/24.

## 2. Routing Verification

Command:
ip route

Default gateway:
10.0.2.2 via eth0.

External connectivity was verified using:

ping -c 4 1.1.1.1

Result:
4 packets transmitted, 4 received, 0% packet loss.

## 3. DNS Configuration

DNS service:
systemd-resolved

DNS server:
192.168.2.1

Resolver configuration:
 /etc/resolv.conf -> /run/systemd/resolve/stub-resolv.conf

## 4. DNS Resolution Tests

Commands:
getent ahostsv4 google.com
resolvectl query google.com

Result:
Google domain resolved successfully to IPv4 and IPv6 addresses.

## 5. DNS Service Logs

Command:
journalctl -u systemd-resolved --no-pager -n 30

Observed:
- systemd-resolved started successfully.
- Clock changes triggered cache flushing.
- DNS server temporarily used UDP instead of UDP+EDNS0.
- No evidence of a current DNS outage.

## 6. DNS Statistics

Command:
sudo resolvectl statistics

Results:
- Total transactions: 10
- Current transactions: 0
- Total timeouts: 0
- Total failure responses: 0
- Cache size: 2

## 7. Troubleshooting Methodology

When investigating connectivity problems:

1. Check network interfaces:
   ip -br addr

2. Check routing:
   ip route

3. Test external connectivity using an IP:
   ping -c 4 1.1.1.1

4. Test DNS resolution:
   getent ahostsv4 google.com

5. Inspect DNS service:
   systemctl status systemd-resolved

6. Review DNS statistics:
   sudo resolvectl statistics

If IP connectivity works but DNS resolution fails,
investigate DNS configuration and the resolver service.

If both fail, investigate network connectivity,
routing, gateway, and firewall configuration.

## 8. Negative DNS Testing

Test command:
resolvectl query nonexistent-domain.invalid

Result:
Name 'nonexistent-domain.invalid' not found.

Analysis:
The DNS resolver returned a negative response for
a reserved invalid domain.

This confirms that a DNS response was received,
rather than a timeout.

The test was performed without modifying
network configuration.

## Host-to-VM Connectivity Testing

### Network Configuration

Windows Host:
192.168.56.1

Ubuntu VM:
192.168.56.20

Interface:
VirtualBox Host-only Network

### Windows to Ubuntu

Command:
ping -n 4 192.168.56.20

Result:
4 packets received, 0% packet loss.

### Ubuntu to Windows

Command:
ping -c 4 192.168.56.1

Result:
100% packet loss.

ARP neighbor entry:
192.168.56.1 lladdr 0a:00:27:00:00:13 STALE

### TCP Connectivity Test

Command (Windows PowerShell):
Test-NetConnection 192.168.56.20 -Port 22

Result:
TcpTestSucceeded: True

### Analysis

TCP connectivity from Windows to Ubuntu was successful.

The failed ICMP test from Ubuntu to Windows does not
prove a network connectivity failure.

Windows Firewall may be filtering inbound ICMP Echo
requests. This is a likely explanation, not a confirmed
root cause.

TCP connectivity to SSH was verified independently.

## 9. SSH Connectivity and Authentication

### TCP Port Verification

Command (Windows PowerShell):
Test-NetConnection 192.168.56.20 -Port 22

Result:
TcpTestSucceeded: True

### SSH Host Fingerprint Verification

The ED25519 host fingerprint was compared
between Windows and Ubuntu.

Result:
Fingerprint matched successfully.

### SSH Login Test

Command (Windows PowerShell):
ssh vagrant@192.168.56.20

Result:
Successful login using password authentication.

Verified identity:
whoami: vagrant
hostname: linux-admin-server

### SSH Connectivity Result

Remote SSH connectivity and password authentication
were successfully verified from the Windows host.

### SSH Security Configuration Review

Command:
sudo sshd -T | grep -E '^(passwordauthentication|pubkeyauthentication|permitrootlogin)'

Effective configuration:

- PermitRootLogin: without-password
- PubkeyAuthentication: yes
- PasswordAuthentication: yes

Assessment:

Public key authentication is enabled.
Root password authentication is restricted.
Password-based authentication remains enabled.

No SSH security settings were modified during this review
to preserve existing Vagrant access.

## 10. Conclusion

Network connectivity and DNS resolution were successfully verified.

No active DNS failures or timeouts were reported during testing.
