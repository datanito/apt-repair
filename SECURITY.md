# Security Policy

## Reporting a vulnerability

Please report security issues privately by email to **info@miladsaraf.com**.
Do not open a public issue for security vulnerabilities.

You can expect an acknowledgement within a few days. Fixes will be released
as commits to this repository; there is no separate update channel.

## Scope notes

`apt-repair.sh` must be run as root and rewrites `/etc/apt/sources.list`.
It backs up the previous file before overwriting it and verifies the Kali
archive key via a `signed-by=` keyring — never commit private keys or
credentials to this repository.
