# .exe Elite — installation and operating-system guide

## 1. Understand the deployment model

.exe Elite is currently a self-hosted web application. The platform executable serves the web console/API; the full agent execution stack additionally depends on PostgreSQL, a container runtime, the runner/worker/egress-proxy images, and an LLM provider if AI-assisted exploration is enabled.

The downloadable Windows/macOS/Linux packages are platform-specific application binaries and launch/support material. They are **not** a one-click installation of the entire backend stack. The most reliable supported deployment for a team is Docker Compose.

## 2. Windows 11

### Recommended full deployment
1. Install the latest supported Docker Desktop for Windows and enable its WSL 2 backend.
2. Install Git for Windows.
3. Download this repository as a ZIP or clone it:
   `git clone https://github.com/YOUR-ORG/YOUR-REPOSITORY.git`
4. Open PowerShell in the repository folder.
5. Copy configuration:
   `Copy-Item .env.example .env`
6. Edit `.env`. Set a strong `POSTGRES_PASSWORD`; generate a unique `ARTEX_RUNNER_TOKEN`; configure LLM credentials in the UI or environment as appropriate. Keep `.env` private.
7. Build the platform, runner, and task sandbox images:

```powershell
docker compose build artex artex-runner
docker compose --profile build-only build artex-worker artex-egress-proxy
docker compose -f docker-compose.yml -f docker-compose.desktop.yml up -d
```

8. Open `http://localhost:8787`.
9. Retrieve the one-time setup token:

```powershell
docker compose logs artex
```

10. Complete `/setup`. Store the admin credentials securely.

### Windows installer package
Download `PARALLAX-Setup-x64.exe` from the GitHub Releases page. Verify its SHA-256 checksum against `SHA256SUMS` before running it. The installer deploys the Windows platform executable and documentation. It does not install Docker Desktop, PostgreSQL, or the sandbox containers. Follow the full deployment steps above for the complete agent platform.

## 3. macOS (Intel and Apple Silicon)

1. Install Docker Desktop for Mac.
2. Install Git (Xcode Command Line Tools or Homebrew).
3. Download the matching release package:
   - Intel: `darwin-amd64`
   - Apple Silicon: `darwin-arm64`
4. Verify the checksum.
5. Extract the ZIP or open the DMG and read the included `README-FIRST.txt`.
6. Clone the repository and configure `.env` as described in the Windows section.
7. Build and start the full stack:

```bash
docker compose build artex artex-runner
docker compose --profile build-only build artex-worker artex-egress-proxy
docker compose -f docker-compose.yml -f docker-compose.desktop.yml up -d
```

8. Visit `http://localhost:8787`.

**Gatekeeper note:** the initial macOS DMG is unsigned/notarised unless the release maintainer configures Apple Developer credentials. macOS may warn when opening it. Do not bypass security warnings for packages whose origin/checksum you have not verified.

## 4. Linux (x64 and ARM64)

1. Install Docker Engine, Docker Compose v2, Git, and the Docker Buildx plugin.
2. Download the archive matching your CPU architecture.
3. Verify its SHA-256 checksum.
4. Extract the archive.
5. Clone the repository and follow the Docker Compose full-deployment steps.
6. Keep data, encryption keys, and configuration on persistent storage with restrictive permissions.

For SELinux systems, consult the upstream `INSTALL.md` and SELinux Compose overlay instructions.

## 5. First-run security checklist

- [ ] Use a unique strong database password.
- [ ] Generate and protect `ARTEX_RUNNER_TOKEN`.
- [ ] Keep `.env`, `keys/`, `data/`, and customer evidence out of Git.
- [ ] Keep the web console bound to `127.0.0.1` unless remote access is intentionally configured.
- [ ] Put remote access behind an authenticated VPN or hardened reverse proxy.
- [ ] Keep sandbox execution enabled; do not disable isolation to work around setup errors.
- [ ] Define explicit allow-lists and exclusions for every engagement.
- [ ] Require operator approval for intrusive/destructive actions.
- [ ] Back up the database and encryption key together.
- [ ] Test restore procedures before production use.

## 6. Troubleshooting

Use the upstream `INSTALL.md`, `docs/SANDBOX.md`, and `SECURITY.md` as the authoritative technical references. In particular, Docker Desktop requires the desktop Compose overlay for the sandbox isolation model described by the upstream project.
