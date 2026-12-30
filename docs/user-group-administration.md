# User and Group Administration

## 1. Overview

This module demonstrates Linux user and group administration,
directory permissions, setgid, and Access Control Lists (ACL).

Three users were created to represent separate operational roles:
administration, development, and support.

## 2. User Accounts

| Username | UID | Primary Group | Home Directory |
|---|---|---|---|
| admin01 | 1001 | linuxadmins | /home/admin01 |
| developer01 | 1002 | developers | /home/developer01 |
| support01 | 1003 | support | /home/support01 |

## 3. Group Membership

- admin01: linuxadmins, sudo
- developer01: developers, support
- support01: support, developers

## 4. Directory Structure

/srv/company/
├── administration/
├── development/
└── support/

## 5. Directory Ownership and Permissions

| Directory | Owner | Group | Permissions |
|---|---|---|---|
| administration | admin01 | linuxadmins | 2770 |
| development | developer01 | developers | 2770 |
| support | support01 | support | 2770 + ACL |

The setgid bit ensures new files and directories inherit
the parent directory's group.

## 6. Access Control Lists

The support directory has an additional ACL entry:

user:admin01:r-x

This grants admin01 read and execute access without
granting write permission.

Default ACL entries are configured so that access rules
can be inherited by newly created files and directories.

## 7. Verification Commands

Inspect user accounts:

getent passwd admin01 developer01 support01

Inspect group membership:

id admin01
id developer01
id support01

Inspect directory permissions:

ls -ld /srv/company/*

Inspect ACL:

getfacl /srv/company/support

## 8. Validation Status

- User accounts verified.
- Primary and supplementary groups verified.
- Directory ownership verified.
- setgid permissions verified.
- ACL and default ACL verified.
