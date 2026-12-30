# Vulnerability Assessment Report — Travel Blog (10.0.2.8)

## Executive Summary
The assessment identified anonymous FTP access, sensitive data in HTML comments, exposed diagnostic/admin paths, and missing server/application access controls.

## Findings & Remediation
- **FTP Misconfiguration**: Disable anonymous access in `vsftpd` and enforce authenticated transfers.
- **Sensitive Data in Source Code**: Remove flags/secrets from HTML comments and client bundles.
- **Insecure File Access (`/robots.txt`, `/c0nf1g/`)**: Restrict diagnostic endpoints (`phpinfo`) and enforce authentication/IP allowlists.
- **Admin Panel Access Control (`/4dm1n/`)**: Add MFA, rate limiting, and network/auth restrictions.
- **Directory & Server Hardening**: Disable directory indexing, apply Apache/Nginx rules (`.htaccess` or server blocks), patch dependencies, and train developers on secure SDLC practices.
