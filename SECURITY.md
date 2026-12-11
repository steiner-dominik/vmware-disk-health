# Security Policy

## Reporting a vulnerability

Please report security issues privately via
[GitHub private vulnerability reporting](https://github.com/steiner-dominik/vmware-disk-health/security/advisories/new)
or by email to `contact@dominik.st`. Please do **not** open a public issue.

You can expect an initial response within a few days. Fixes ship as a new release
as soon as they are verified.

## Supported versions

Only the latest release is supported. Please update before reporting.

## Design notes

- No secrets are committed to this repository. Host credentials live in
  `config.yaml` / the Home Assistant options; the generated SSH key and the pinned
  host keys stay in the data directory.
- Only read-only commands are run on the ESXi hosts (`esxcli … list/get`, optional
  `smartctl`). Each host key is pinned on first contact.
- The standalone web UI has **no login**: run it on a trusted network or behind a
  reverse proxy with authentication. In Home Assistant it is only reachable through
  ingress, which handles authentication.
