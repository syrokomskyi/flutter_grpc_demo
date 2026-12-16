# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Changed

- Raised the minimum Dart SDK constraint to `>=3.13.0 <4.0.0` / `>=3.14.0 <4.0.0` / `>=3.8.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `material_ui` `^1.14.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the demo to the stabilized fleet baseline as part of the fleet-wide major version reset.
- Mechanically advanced the private client and server artifacts to 1.0.0.
- Mechanically advanced the already-1.x shared-contract artifact to 2.0.0 under the agreed major-increment rule.
- Applied the current Flutter tool's Windows scaffold migration in the client so local builds no longer rewrite the runner project.
- Pinned dependency constraints and documented run/verification workflows.

### Fixed

- Repaired the server entrypoint.
- Added deterministic component tests.
- Hardened client resource and error handling.

## 0.1.0

### Added

- Initial version.
