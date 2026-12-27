# Releasing Kasm workspace source and images

This repository independently packages several upstream applications as Kasm workspaces. The images have established Kasm compatibility tags (`1.19.0` and `latest`) which are mutable and are **not** a SemVer release of the entire collection. The separate Social Analyzer application image also has an upstream commit tag.

## Image updates

Existing per-workspace builds update the affected images; ordinary changes should not force rebuilds of unrelated images. Use the compatibility tag referenced by the [Kasm registry](https://github.com/DoubtfulTurnip/doubtfulturnip-kasm-registry) and an immutable OCI digest when exact reproducibility matters.

For an intentional image publication, verify the build and smoke checks for the affected workspace, confirm the resulting GHCR reference and digest, and document the exact upstream versions/revisions. Preserve Kasm compatibility tags and the existing registry contract. Do not claim that a mutable image tag is a fixed release snapshot.

## Source release checklist

1. Choose an intentional, meaningful merged source revision on `main` and verify all required checks. Choose an independent SemVer tag (`vMAJOR.MINOR.PATCH`) for the packaging source: patch for fixes, minor for compatible new features, major for incompatible changes.
2. Confirm redistribution rights for all material included in the source archive, including third-party assets and any copied code. Assess the actual built layers, notices, corresponding-source obligations and upstream terms before publishing any new image artifacts. Epagneul redistribution permission is unverified; do not publish a new Epagneul artifact or claim a complete verified image snapshot.
3. Review existing workflow tag triggers and avoid rebuilding all images merely to create a source release. If a trusted release workflow is needed, review it separately rather than bypassing required checks.
4. Create an explicit GitHub Release on the reviewed commit with plain-language release notes, compatibility requirements and any limitations. When rights are confirmed, the automatically generated source archives are sufficient; OCI packages are downloaded through GHCR, not duplicated as large release attachments.
5. Link only verified, appropriately distributable image digests in release notes. A source release does not mean every image was rebuilt from that commit or that all images are cleared for redistribution.
6. Verify the GitHub Release, exact tag commit and archive links after publication.

Do not publish releases solely for documentation updates, routine dependency-only merges, or to create an artificial download. Do not attach new binaries under unverified terms. Until a meaningful, documented and appropriately licensed release is ready, use reviewed repository commits and independently verified existing image digests.
