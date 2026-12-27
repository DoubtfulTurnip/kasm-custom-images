# Custom Kasm Workspace Images

[![CI](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/ci.yml) [![Upstream versions](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/check-versions.yml/badge.svg?branch=main)](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/check-versions.yml) [![Kasm 1.19.x](https://img.shields.io/badge/Kasm-1.19.x-blue)](https://doubtfulturnip.github.io/doubtfulturnip-kasm-registry/)

Browser-accessible Kasm workspaces for security research, investigations and digital forensics. Images are built from the Dockerfiles here and published to [GitHub Container Registry](https://github.com/DoubtfulTurnip?tab=packages).

I build and maintain this primarily for my own use, with substantial help from AI. I share it in the hope it may be useful to others; feedback is welcome.

**[Quick start](#quick-start) · [Workspaces](#workspaces) · [Building from source](#building-from-source) · [Updates and versions](#updates-and-versions) · [Security and licensing](#security-and-licensing)**

## Quick start

Requirements: Kasm Workspaces 1.19.x, an amd64 host and administrator access to add a registry.

1. In Kasm, open **Admin → Workspaces → Workspaces Registry**.
2. Select **Add new**, enter the registry URL below and add the registry.
3. Select a workspace, then install and launch it in your Kasm instance.

```text
https://doubtfulturnip.github.io/doubtfulturnip-kasm-registry/
```

See [the companion registry](https://github.com/DoubtfulTurnip/doubtfulturnip-kasm-registry) and [Kasm's registry documentation](https://kasmweb.com/docs/develop/guide/workspace_registry.html).

## Workspaces

| Workspace | Purpose | Image name |
| --- | --- | --- |
| [BloodHound CE](BloodHound-Kasm/) | Active Directory and Azure attack-path analysis | `bloodhound-kasm` |
| [Epagneul](Epagneul-Kasm/) | Graphical Windows event-log analysis | `epagneul-kasm` |
| [Sherlock](SherlockWebUI-Kasm/) | Username research using a Streamlit interface | `sherlockwebui-kasm` |
| [Slasher](Slasher-Kasm/) | Bulk VirusTotal IOC lookups and filtering | `slasher-kasm` |
| [Social Analyzer](SocialAnalyzer-Kasm/) | Online-profile research; separate application image | `socialanalyzer-kasm` |
| [Takajō](Takajo-Kasm/) | Windows EVTX forensics with Hayabusa, Takajō and Chainsaw | `takajo-kasm` |
| [TruffleHog](Trufflehog-Kasm/) | Secrets scanning via a Streamlit interface | `trufflehog-kasm` |
| [Web-Check](Webcheck-Kasm/) | Website infrastructure and security information | `webcheck-kasm` |

All image names use the `ghcr.io/doubtfulturnip/` namespace.

## Building from source

Docker with BuildKit and build access to the upstream images and dependencies is required. For example, from the repository root:

```bash
docker build -t sherlockwebui-kasm:local ./SherlockWebUI-Kasm
```

Social Analyzer also has a separate [application Dockerfile](SocialAnalyzer-Kasm/app.Dockerfile). Consult the workspace-specific README and [Kasm custom image documentation](https://www.kasmweb.com/docs/latest/how_to/building_images.html) before deploying.

## Updates and versions

The build workflows target Linux amd64 and publish the Kasm compatibility tag `1.19.0` and `latest`. These tags can change over time; pin an image digest for reproducible deployments. Upstream versions or source revisions are defined by the Dockerfiles and requirements files. Scheduled upstream-version checks and per-workspace builds are available under [Actions](https://github.com/DoubtfulTurnip/kasm-custom-images/actions); inspect their results before deploying new images.

For deliberate source releases and OCI image versioning, see the [release checklist](RELEASING.md).

## Security and licensing

Use these tools only for authorised investigations. BloodHound, Epagneul, Slasher and Social Analyzer use Docker-in-Docker and the companion registry requests privileged containers; assess the risk and use isolated, trusted workspace hosts. Some tools contact external services; review what data is transmitted, the service terms and required API access. Never publish sensitive findings or credentials in issues.

| Upstream project | Original author / organisation | Licence information |
| --- | --- | --- |
| [BloodHound CE](https://github.com/SpecterOps/BloodHound) | SpecterOps | [Apache-2.0](https://github.com/SpecterOps/BloodHound/blob/e41944e404ce160681beaa5ec73c16e25cfba268/LICENSE) |
| [Epagneul](https://github.com/jurelou/epagneul) | jurelou | No licence file found at the packaged [0.4.1 tag](https://github.com/jurelou/epagneul/tree/0.4.1). Redistribution permission is not verified. |
| [Sherlock](https://github.com/sherlock-project/sherlock) | Sherlock Project | [MIT](https://github.com/sherlock-project/sherlock/blob/v0.16.2/LICENSE) |
| [Slasher](https://github.com/Hexastrike/Slasher) | Hexastrike | [MIT](https://github.com/Hexastrike/Slasher/blob/47ce2295153c7abe3f6b09bcb31885c617ec60f2/LICENSE) |
| [Social Analyzer](https://github.com/qeeqbox/social-analyzer) | qeeqbox | [AGPL-3.0](https://github.com/qeeqbox/social-analyzer/blob/c585f429dcd08f390a47b5817946b880df0cc534/LICENSE) |
| [Hayabusa](https://github.com/Yamato-Security/hayabusa) | Yamato Security | [Reciprocal Public License 1.5 (RPL-1.5)](https://github.com/Yamato-Security/hayabusa/blob/v4.6.1/LICENSE.txt), at v4.6.1 |
| [Hayabusa rules](https://github.com/Yamato-Security/hayabusa-rules) | Yamato Security and individual rule authors | [Detection Rule License 1.1](https://github.com/Yamato-Security/hayabusa-rules/blob/259081afba55d11a2d121dc86116243a46781051/LICENSE.md) at the reviewed upstream revision; preserve individual rule attribution |
| [Takajō](https://github.com/Yamato-Security/takajo) | Yamato Security | [AGPL-3.0](https://github.com/Yamato-Security/takajo/blob/v2.17.0/LICENSE.txt) |
| [Chainsaw](https://github.com/WithSecureOpenSource/chainsaw) | WithSecure | [GPL-3.0](https://github.com/WithSecureOpenSource/chainsaw/blob/v2.16.5/LICENCE) |
| [TruffleHog](https://github.com/trufflesecurity/trufflehog) | Truffle Security | [AGPL-3.0](https://github.com/trufflesecurity/trufflehog/blob/v3.101.0/LICENSE) |
| [Web-Check](https://github.com/lissy93/web-check) | Alicia Sykes (Lissy93) | [MIT](https://github.com/lissy93/web-check/blob/2.4.0/LICENSE) |
| [Streamlit](https://github.com/streamlit/streamlit) | Streamlit maintainers and contributors | [Apache-2.0](https://github.com/streamlit/streamlit/blob/develop/LICENSE) |
| [Gobuster](https://github.com/OJ/gobuster) | OJ Reeves and contributors | [Apache-2.0](https://github.com/OJ/gobuster/blob/master/LICENSE) |
| [SecLists](https://github.com/danielmiessler/SecLists) | Daniel Miessler and contributors | [MIT](https://github.com/danielmiessler/SecLists/blob/master/LICENSE), subject to individual content notices |

Credit also goes to [Kasm Technologies](https://github.com/kasmtech/workspaces-images) for the workspace image foundations. The upstream source repository's licence covers its own source, not all components in resulting images.

The versions and source revisions above reflect the reviewed Dockerfiles as of 28 December 2026; scheduled updates can change them. Images may include other operating-system packages, dependencies, rules and assets that carry separate licences or notices. Product names and logos belong to their respective rights holders; inclusion does not establish permission for reuse.

This project provides independent packaging and integration, not authorship of the upstream software. Verified original wrapper code in four specific listed paths are available under [MIT](FIRST_PARTY_LICENSE.md). No repository-wide or container-image licence is granted. Retain upstream notices and comply with applicable licence terms, including corresponding-source and attribution obligations. The source links are not a claim that every distributed image satisfies all requirements. In particular, the Epagneul redistribution rights could not be verified; obtain permission before redistribution.
