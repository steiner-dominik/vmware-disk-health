# Changelog

All notable changes to this project. Versions follow CalVer `YYYY.M.N`
(earlier releases used `vYY.MM.DD.N`; see the GitHub releases for them).

## Unreleased

### Changed
- Versioning switched to CalVer `YYYY.M.N`; the release tag is the only version
  (no more version in `pyproject.toml` / `__init__.py`). **Actions → Release → Run
  workflow** cuts the next version.
- Python 3.15 everywhere (image, CI, `requires-python`, `.python-version`).
- The image installs the dependencies from `uv.lock` with hash checking.
- `docker-compose.yml` renamed to `compose.yaml`.
- Test fixtures and `config.example.yaml`: host names, serial numbers and WWNs anonymized.

### Added
- Release images get SBOM and build-provenance attestations; multi-arch build on every PR.
- gitleaks secret scan, OpenSSF Scorecard, monthly GHCR cleanup (dry run), `SECURITY.md`.
- Dependabot patch/minor updates merge automatically once CI is green.
