# Lab Walkthrough

1. **Deploy Target VM (`VulnVM`)**: Ubuntu 22.04.1 LTS (`vulnma`, 1024 MB RAM, NAT adapter, `CTF-disk001.vdi`), IP `10.0.2.8`.
2. **Reconnaissance**: Run `nmap -A 10.0.2.8` from Kali Linux. Observed FTP (`vsftpd 3.0.5`, anonymous enabled), SSH (`OpenSSH 8.9p1`), and HTTP (`Apache 2.4.52`, "Travel Blog").
3. **FTP Assessment**: Verified anonymous login and retrieved `flag1.txt`.
4. **Web & Source Review**: Inspected `/`, `/pages/BlogsComponent.html`, and `/pages/BlogPostComponent.html` (HTML comment flag).
5. **Directory Discovery & Proxy Analysis**: Checked `/robots.txt`, `/c0nf1g/` (`PHP 7.4.30` info), and `/4dm1n/` (HTML comment + Burp Suite request/response review).
