# Conducting Vulnerability Assessment and Penetration Testing on a Simulated Web Application Environment

Course-end cybersecurity project by **Haritha S Nair** (`harithasarachandran@gmail.com`), documenting reconnaissance, vulnerability assessment, and reporting against a simulated **Travel Blog** CTF VM (`vulnma`, Ubuntu 22.04.1 LTS, IP `10.0.2.8` in VirtualBox) from Kali Linux.

> **Scope & Safety Note:** Authorized lab/CTF documentation only. Do not run active scanning or enumeration commands against targets outside an explicit lab environment.

## Repository Structure

```text
vapt-travel-blog-ctf/
├── README.md
├── LICENSE
├── .gitignore
├── scripts/
│   ├── 01-Recon-Scan.sh
│   ├── 02-Ftp-Enum.sh
│   └── 03-Web-Enum.sh
├── docs/
│   ├── walkthrough.md
│   └── findings-report.md
└── findings/
    └── findings.json
```

## Quick Start (Authorized Lab)

```bash
export TARGET_IP="10.0.2.8"
./scripts/01-Recon-Scan.sh "$TARGET_IP"
./scripts/02-Ftp-Enum.sh "$TARGET_IP"
./scripts/03-Web-Enum.sh "$TARGET_IP"
```

## Findings Summary

| ID | Area | Summary | Severity |
|---|---|---|---|
| VAPT-01 | FTP (`vsftpd 3.0.5`) | Anonymous FTP login allowed; exposed `flag1.txt` | High |
| VAPT-02 | Source Code Exposure | Flag comment embedded in `BlogPostComponent.html` footer | Medium |
| VAPT-03 | Exposed Endpoints | `/robots.txt` and `/c0nf1g/` (`phpinfo` / PHP 7.4.30) accessible | High |
| VAPT-04 | Admin Panel (`/4dm1n/`) | Source comment and intercepted HTTP traffic exposed flags | High |
| VAPT-05 | Directory / Config Hardening | Missing access controls and directory hardening on Apache | Medium |
