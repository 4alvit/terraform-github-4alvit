# Changelog

## Unreleased

- Update the disclosed local provider to 6.13.0-openssf.4, built with Go 1.27.5 and x/net 0.64.0. This addresses the Go standard library advisories GO-2026-7037, GO-2026-7038, GO-2026-7039, GO-2026-7049, GO-2026-7051 and GO-2026-7052 and the x/net copies of GO-2026-7051 and GO-2026-7052, preserving the complete source-qualified lock graph; existing HCP providers and infrastructure are unchanged.
- Complete the one-review policy for both voice projects and the Home Assistant Terraform repository, retaining their existing CI checks and administrator/owner exceptions. Validate the reviewed plan before applying; the broader security rollout remains separately controlled.

- Update the disclosed local provider to 6.13.0-openssf.3 with x/net 0.62.0 and its compatible transitive modules, addressing GO-2026-6860 and GO-2026-6866. Preserve the complete source-qualified lock graph; existing HCP providers and infrastructure are unchanged.

## [0.2.0] - 2026-10-17

### Security

- Add the explicitly labelled GitHub provider 6.13.0-openssf.1 local derivative with Go 1.27.2 and patched x/net, x/text, x/crypto and grpc dependencies. This addresses source-reachable dependency findings including GO-2026-6607 and GO-2026-6629 in the supported independent local deployment; it does not replace the official provider in existing HCP deployments.
- Document the separate, dated OpenTofu applicability assessment, strict transport checks and engine/provider integrity requirements. See [the complete profile](docs/SECURE_PROVIDER.md). No project CVE is assigned.

### Changed

- Require one approving review while preserving stale-review dismissal, CI requirements and existing resource identities.
- Preserve existing GitHub policy during state reconciliation, keep private integration inputs protected, and manage the deployment endpoint as an Actions secret.
- Persist the EPG Actions approval policy and correct the provider import identifier for the existing endpoint secret.

- Document the verified strict Terraform/provider TLS profile and source-release scope.
- Add governance, conduct and a one-year roadmap without changing live infrastructure.

### Upgrade

This is a source-only release with governance and state-management changes, not an applied infrastructure plan. Review the changes from 0.1.0 before using the configuration. Preserve the existing state and workspace bindings; import or forget only the explicitly reviewed resource identities, and inspect a fresh state-aware plan before any apply. Never apply this source against an empty replacement state. Where documented, run the review-policy reconciliation command after Terraform to preserve the additional Copilot setting. The independently patched provider profile is opt-in and does not replace the official HCP provider automatically. Keep the prior source tag and a protected state backup for rollback.

## [0.1.0] - 2026-10-08

### Changes

- Establish the first versioned source release of the 4alvit GitHub configuration.
- Document public contribution, private vulnerability reporting, policy validation
  and the distinction between a source change and an applied infrastructure change.
- Define an explicit active public-code repository scope, two current approvals,
  stale-review dismissal, last-push approval, resolved discussions and no review
  bypass for that scope. Preserve private, archived and profile exclusions.
- Validate the public policy with an offline mocked provider and scan Terraform
  with the pinned TFLint ruleset.

### Upgrade

This is Terraform source, not an applied plan or a deployment. Use the versions
and commands in CONTRIBUTING.md, preserve the existing state/workspace bindings,
and review the real state-aware plan before applying. Never initialize an empty
state to apply this configuration to existing infrastructure. When importing
existing rules, use their actual IDs and retain unrelated repository settings.

### Security

The release adds source policy for secret scanning, push protection and private
vulnerability reporting, and strengthens public repository review requirements.
A source release does not assert that every remote rule has already been applied.
No project CVE is assigned to this release. See SECURITY.md for confidential reports.
