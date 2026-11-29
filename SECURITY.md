# Security Policy

## Supported versions

Security fixes are applied on the `main` branch of
[linuslin-cto/Sculpt](https://github.com/linuslin-cto/Sculpt).

## Reporting a vulnerability

Please **do not** open a public issue for security-sensitive reports.

Email or privately message the maintainer via GitHub, and include:

- a short description of the issue
- steps to reproduce (PoC if possible)
- affected commit / release if known
- any suggested remediation

We aim to acknowledge reports within a few days and will coordinate disclosure
after a fix is available.

## Secrets & credentials

Never commit `.env`, API keys, or tokens. Use the gitignored `.env` file and
prefer environment variables in CI. Local run artifacts under `runs/` may contain
task context — treat them as sensitive.
