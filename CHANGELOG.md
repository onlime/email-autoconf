# CHANGELOG

## [2026.x (Unreleased)](https://github.com/onlime/email-autoconf/compare/2026.12.1...main)

## [2026.12.1 (2026-12-24)](https://github.com/onlime/email-autoconf/compare/2026.12...2026.12.1)

> If you use STARTTLS (`IMAP_SERVER_SSL` or `SMTP_SERVER_SSL` turned off), please upgrade. Accounts that were set up on Apple devices with the mobileconfig profile should be checked: SSL must be turned on.

- Mobileconfig: with STARTTLS, the profile told Apple Mail not to use encryption
- Mobileconfig: fixed the profile being refused by macOS, as `PayloadUUID` and `PayloadIdentifier` were used twice #3
- Autodiscover: with STARTTLS, respond with `<Encryption>TLS</Encryption>` and `<SSL>off</SSL>` instead of `Auto` and `on` #5
- Environment variables: `False`, `0`, `no` and `off` now turn a boolean parameter off, e.g. `IMAP_SERVER_SSL=False` #6
- Minimum Python version is now 3.13 (Debian 13)
- The project has moved from GitLab to [GitHub](https://github.com/onlime/email-autoconf). To get updates in an existing checkout, run `git remote set-url origin https://github.com/onlime/email-autoconf.git`.

## [2026.12 (2026-12-23)](https://github.com/onlime/email-autoconf/compare/2026.03...2026.12)

> **Security release.** Please upgrade, especially if you use `DB_TYPE = 'mysql'` with `%u` in `SELECT_DISPLAY_NAME`, as in `instance/settings.py_example`. If you cannot upgrade right away, set `SELECT_DISPLAY_NAME = None`.

- **Security:** Fixed SQL injection through the email address, exploitable without a login if `SELECT_DISPLAY_NAME` contains `%u`. Reported by [kta1kri](https://github.com/kta1kri).
- **Security:** Fixed cross-site scripting through the email address in all XML responses, by escaping all values in the templates ([issue 8](https://gitlab.com/onlime/email-autoconf/-/issues/8) and [issue 9](https://gitlab.com/onlime/email-autoconf/-/issues/9) on GitLab)
- **Security:** Upgraded PyMySQL to 1.2.4, which fixes further SQL injection issues in PyMySQL
- Autodiscover: respond with status 400 to requests with more than one `EMailAddress`
- Upgraded all pip packages: cryptography 51, GitPython 3.2, PyMySQL 1.2, requests 2.34, sentry-sdk 2.78, xmltodict 1.1
- Minimum Python version is now 3.11
- Fixed Docker build: removed `libperconaserverclient22-dev`, which is no longer installable
- Fixed the required Debian packages in `docs/documentation.md` ([issue 4](https://gitlab.com/onlime/email-autoconf/-/issues/4) on GitLab)

## [2026.03 (2026-03-07)](https://github.com/onlime/email-autoconf/compare/2023.11...2026.03)

- Close database connection after every request
- Upgraded to Flask 3.1
- Updated testing / Docker images to `python:3.13-trixie`, `percona/percona-server:8.4` (Percona for MySQL Server 8.4)

## [2023.11 (2023-11-28)](https://github.com/onlime/email-autoconf/compare/2023.10...2023.11)

- Added `cryptography` requirement (fixes `RuntimeError: 'cryptography' package is required for sha256_password or caching_sha2_password auth methods`)

## [2023.10 (2023-10-25)](https://github.com/onlime/email-autoconf/compare/674848d...2023.10)

- Upgraded to Flask 3.0
- Minimum Python version is now 3.9
- Updated testing / Docker image to `python:3.11-bookworm`
- Replaced MySQL Connector/Python (mysql-connector-python) by [PyMySQL](https://pypi.org/project/pymysql/)
- Improved PEP8 Python code style: Added configuration for [YAPF](https://github.com/google/yapf) and applied yapf formatting rules, linting with [Flake8](https://flake8.pycqa.org/)
- Added HOWTO for local testing to `docs/documentation.md`

## [2021.8 (2021-08-25)](https://github.com/onlime/email-autoconf/tree/674848d)

- First public release
