# Custom Kasm Workspace Images

[![CI](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/ci.yml) [![Upstream versions](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/check-versions.yml/badge.svg?branch=main)](https://github.com/DoubtfulTurnip/kasm-custom-images/actions/workflows/check-versions.yml) [![Kasm 1.19.x](https://img.shields.io/badge/Kasm-1.19.x-blue)](https://doubtfulturnip.github.io/doubtfulturnip-kasm-registry/)

Browser-accessible Kasm workspaces for security research, investigations and digital forensics. Images are built from the Dockerfiles here and published to [GitHub Container Registry](https://github.com/DoubtfulTurnip?tab=packages).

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

## Security and licensing

Use these tools only for authorised investigations. BloodHound, Epagneul, Slasher and Social Analyzer use Docker-in-Docker and the companion registry requests privileged containers; assess the risk and use isolated, trusted workspace hosts. Some tools contact external services; review what data is transmitted, the service terms and required API access. Never publish sensitive findings or credentials in issues.

| Upstream project | Licence information |
| --- | --- |
| [BloodHound CE](https://github.com/SpecterOps/BloodHound) | [Apache-2.0](https://github.com/SpecterOps/BloodHound/blob/main/LICENSE) |
| [Epagneul](https://github.com/jurelou/epagneul) | No licence declared in the upstream repository according to existing project documentation; verify permission before redistribution. |
| [Sherlock](https://github.com/sherlock-project/sherlock) | [MIT](https://github.com/sherlock-project/sherlock/blob/master/LICENSE) |
| [Slasher](https://github.com/hexastrike/slasher) | [MIT](https://github.com/hexastrike/slasher/blob/main/LICENSE) |
| [Social Analyzer](https://github.com/qeeqbox/social-analyzer) | [AGPL-3.0](https://github.com/qeeqbox/social-analyzer/blob/main/LICENSE) |
| [Hayabusa](https://github.com/Yamato-Security/hayabusa) | [AGPL-3.0](https://github.com/Yamato-Security/hayabusa/blob/main/LICENSE) |
| [Takajō](https://github.com/Yamato-Security/takajo) | [AGPL-3.0](https://github.com/Yamato-Security/takajo/blob/main/LICENSE) |
| [Chainsaw](https://github.com/WithSecureLabs/chainsaw) | [GPL-3.0](https://github.com/WithSecureLabs/chainsaw/blob/master/LICENSE) |
| [TruffleHog](https://github.com/trufflesecurity/trufflehog) | [AGPL-3.0](https://github.com/trufflesecurity/trufflehog/blob/main/LICENSE) |
| [Web-Check](https://github.com/Lissy93/web-check) | [MIT](https://github.com/Lissy93/web-check/blob/master/LICENSE) |

Upstream software retains its own notices and licence requirements. No repository-wide licence is declared for this packaging project. Consult the applicable terms before redistribution; upstream source links alone do not necessarily satisfy all obligations.
