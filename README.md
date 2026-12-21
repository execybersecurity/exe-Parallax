# .exe PARALLAX

**Adversarial Security Intelligence**  
*Expose the invisible. Validate the impossible.*

An AI-assisted, evidence-driven security testing platform by .exe Cybersecurity Solutions.

This repository is an enhanced productisation and release-packaging layer built on the supplied ARTEX codebase. It retains the upstream application architecture and adds .exe product documentation plus a cross-platform release pipeline.

> **Important project lineage and licence notice**
>
> This is a derivative distribution of ARTEX. The upstream project identifies itself as the community continuation of work originally by Autumn-27 and is maintained at [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX). The supplied source is licensed under **GNU AGPL-3.0**. This enhanced distribution retains that licence and the upstream notices. It must not be represented as wholly proprietary software. Review `LICENSE`, `ARTEX-UPSTREAM-README.md`, and all third-party notices before commercial distribution. Publish the complete corresponding source of any modified version as required by AGPL-3.0.

## Product identity

Official brand assets and usage rules are in `brand/`. The web console metadata and authentication screens use the .exe PARALLAX identity. Internal ARTEX identifiers remain where required for upstream compatibility and traceability.

## Product direction

.exe Elite is intended to give authorised security teams a unified workflow for:

- Asset discovery and attack-surface mapping.
- AI-assisted test planning and task orchestration.
- Controlled execution of approved security tools.
- Scope-aware testing and human approval gates.
- HTTP traffic capture and evidence-linked findings.
- Asset coverage, task history, and reporting workflows.
- Self-hosted operation with customer-controlled infrastructure.

The current upstream application is a **self-hosted web platform**, not a native desktop GUI. The Windows `.exe`, macOS `.dmg`/ZIP, and Linux archives produced by the release pipeline package the platform executable and supporting instructions. They do not silently install PostgreSQL, Docker, sandbox worker images, or LLM services. For a complete production deployment, use the Docker Compose deployment described in `docs/EXE-ELITE-INSTALLATION.md`.

## Supported release targets

| Platform | Release deliverable | Architecture |
|---|---|---|
| Windows 11 | `PARALLAX-Setup-x64.exe` installer + portable ZIP | x64 |
| macOS | DMG + ZIP | Intel x64 and Apple Silicon arm64 |
| Linux | ZIP/TAR archive | x64 and ARM64 |

Windows ARM64 is not included in this first release pipeline. Linux distributions and macOS versions should be validated against the release notes before production rollout.

## Quick start — full deployment

1. Install Docker Desktop (Windows/macOS) or Docker Engine + Compose v2 (Linux).
2. Install Git.
3. Clone this repository.
4. Copy `.env.example` to `.env`.
5. Set a strong unique `POSTGRES_PASSWORD` and generate `ARTEX_RUNNER_TOKEN` with a cryptographically secure random value.
6. Build the main service and the sandbox images, then start the stack:

```bash
git clone https://github.com/YOUR-ORG/YOUR-REPOSITORY.git
cd YOUR-REPOSITORY
cp .env.example .env
# Edit .env before starting. Never commit .env or real API keys.
docker compose build artex artex-runner
docker compose --profile build-only build artex-worker artex-egress-proxy
docker compose up -d
```

On Docker Desktop for Windows/macOS, use the desktop overlay documented by the upstream installation guide:

```bash
docker compose -f docker-compose.yml -f docker-compose.desktop.yml up -d
```

Open `http://localhost:8787`. Complete the first-run setup using the one-time setup token printed in the application logs. Do not publish the console directly to the public internet.

## Build installers and releases

A GitHub Actions workflow is provided at `.github/workflows/exe-product-release.yml`. When pushed to GitHub, create a version tag such as `v1.0.0` to build platform packages and publish a GitHub Release. The workflow creates:

- Windows x64 setup executable using Inno Setup.
- macOS Intel and Apple Silicon binaries packaged in a DMG and ZIP.
- Linux x64 and ARM64 ZIP packages.
- SHA-256 checksums.

The macOS packages are **not notarised or Developer ID signed** by default. Before public commercial distribution, configure Apple Developer signing/notarisation credentials and add the signing/notarisation steps. Likewise, sign the Windows installer with a trusted code-signing certificate to reduce SmartScreen warnings.

## Security and responsible use

Use this platform only against systems you own or have explicit written permission to test. Define and verify scope before launching tasks. Keep the target gate and sandbox protections enabled. Review findings and evidence before delivering reports. Never commit credentials, customer data, traffic captures, private keys, or unredacted test evidence to GitHub.

See:
- `SECURITY.md` — vulnerability reporting and security posture.
- `docs/EXE-ELITE-INSTALLATION.md` — operating-system deployment guide.
- `docs/EXE-ELITE-RELEASES.md` — release packaging and GitHub upload steps.
- `ARTEX-UPSTREAM-README.md` — original upstream technical documentation.

## Product ownership and support

Product branding and release documentation: **.exe Cybersecurity Solutions**  
Website: https://www.execybersecurity.co.za  
Email: info@execybersecurity.co.za

The upstream codebase and its contributors retain their respective copyrights and licence rights. The .exe product layer does not transfer ownership of upstream code.
"# exe-Parallax" 
