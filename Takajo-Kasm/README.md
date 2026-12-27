# Takajo — Kasm Workspace

A custom Kasm workspace container for Windows event log analysis, combining three tools: [Hayabusa](https://github.com/Yamato-Security/hayabusa) (timeline generation), [Takajō](https://github.com/Yamato-Security/takajo) (post-processing), and [Chainsaw](https://github.com/WithSecureLabs/chainsaw) (Sigma-based threat hunting).

## Usage

Pull from GitHub Container Registry:

```bash
docker pull ghcr.io/doubtfulturnip/takajo-kasm:latest
```

Or deploy via the [DoubtfulTurnip Kasm Registry](https://doubtfulturnip.github.io/doubtfulturnip-kasm-registry/).

## Building from Source

```bash
cd Takajo-Kasm
docker build -t takajo-kasm:latest .
```

## Base Image

Built on `kasmweb/ubuntu-noble-desktop:1.19.0-rolling-daily`

## Components

- **[Hayabusa](https://github.com/Yamato-Security/hayabusa)** — Fast Windows event log timeline generator
- **[Takajō](https://github.com/Yamato-Security/takajo)** — Post-processing and analysis of Hayabusa results
- **[Chainsaw](https://github.com/WithSecureLabs/chainsaw)** — Sigma rule-based threat hunting across event logs

## Attribution and Licensing

- **Hayabusa** by Yamato Security — [Reciprocal Public License 1.5 (RPL-1.5)](https://github.com/Yamato-Security/hayabusa/blob/v4.6.1/LICENSE.txt) — source: https://github.com/Yamato-Security/hayabusa
- **Takajō** by Yamato Security — [AGPL-3.0](https://github.com/Yamato-Security/takajo/blob/v2.17.0/LICENSE.txt) — source: https://github.com/Yamato-Security/takajo
- **Chainsaw** by WithSecure Labs — [GPL-3.0](https://github.com/WithSecureOpenSource/chainsaw/blob/v2.16.5/LICENCE) — source: https://github.com/WithSecureLabs/chainsaw
- **Hayabusa rules** by Yamato Security and individual rule authors — [Detection Rule License 1.1](https://github.com/Yamato-Security/hayabusa-rules/blob/259081afba55d11a2d121dc86116243a46781051/LICENSE.md) at the reviewed upstream revision — source: https://github.com/Yamato-Security/hayabusa-rules

The pinned tool versions were reviewed on 28 December 2026. Rules and other components may carry separate terms; retain original author fields and notices. Refer to the exact upstream versions and applicable licence terms when redistributing images.
