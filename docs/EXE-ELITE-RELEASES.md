# .exe Elite — GitHub release and upload guide

## A. Create the GitHub repository

1. Sign in to GitHub.
2. Select **New repository**.
3. Use a clear name such as `exe-parallax`.
4. Set visibility deliberately. A public repository makes the AGPL source available to everyone; a private repository does not remove AGPL obligations when you distribute binaries or provide network access to users.
5. Do not initialise the repository with another README, licence, or `.gitignore` because this project already contains them.
6. Create the repository.

## B. Prepare the source locally

1. Extract `PARALLAX-Penetration-Testing-Enhanced.zip`.
2. Open the extracted `ARTEX-main` directory.
3. Review `README.md`, `LICENSE`, `SECURITY.md`, `.env.example`, and the upstream attribution.
4. Search for secrets before uploading. Never upload `.env`, real API keys, passwords, tokens, private certificates, customer traffic, or test reports.
5. Rename the local folder if desired, for example `exe-parallax`. Do not rename internal Go module paths or package identifiers without a deliberate code migration.

## C. Upload using GitHub Desktop (easiest)

1. Install GitHub Desktop from the official GitHub website.
2. Open GitHub Desktop and sign in.
3. Choose **File → Add Local Repository** and select the extracted project folder.
4. If GitHub Desktop says it is not a repository, choose **create a repository** in that folder; do not overwrite the existing project files.
5. Review the changed-file list. Confirm `.env`, `data/`, `keys/`, local databases, and private evidence are excluded.
6. Enter a commit summary such as `Initial .exe Elite product release`.
7. Select **Commit to main**.
8. Select **Publish repository**.
9. Choose the GitHub repository created in section A and publish.

## D. Upload using Git command line

Open Terminal/PowerShell in the project root:

```bash
git init
git add .
git status --short
```

Inspect the staged files. If any secret or customer data appears, stop, remove it from the staging area and add an appropriate `.gitignore` rule. Then:

```bash
git commit -m "Initial .exe Elite product release"
git branch -M main
git remote add origin https://github.com/YOUR-ORG/exe-parallax.git
git push -u origin main
```

Replace `YOUR-ORG` with the actual GitHub organisation or username. If a remote already exists, inspect it with `git remote -v` rather than adding a second remote.

## E. Enable automated release builds

1. On GitHub, open the repository's **Actions** tab.
2. Enable GitHub Actions if prompted.
3. Open **Settings → Actions → General**.
4. Ensure workflows are allowed to run and that the repository's token permissions permit creating releases. The workflow declares the permissions it needs.
5. Push a version tag from the local project:

```bash
git tag -a v1.0.0 -m ".exe PARALLAX v1.0.0"
git push origin v1.0.0
```

6. Open **Actions** and monitor `.exe PARALLAX Cross-Platform Release`.
7. When successful, open **Releases**. The workflow publishes Windows setup, macOS DMG/ZIP, Linux archives, and `SHA256SUMS`.

For a test build without publishing a release, use **Actions → .exe PARALLAX Cross-Platform Release → Run workflow**.

## F. Configure signing before commercial public distribution

The initial pipeline produces unsigned Windows/macOS packages. For a professional customer release:
- Windows: obtain a code-signing certificate and sign the installer and executable; protect the signing key in GitHub Actions secrets or a managed signing service.
- macOS: use an Apple Developer ID Application certificate, hardened runtime, notarisation credentials, and staple the notarisation ticket to the DMG.
- Generate and publish checksums and a software bill of materials (SBOM).
- Test installation, upgrade, rollback, and uninstall on clean Windows 11, Intel Mac, Apple Silicon Mac, Ubuntu/Debian, and at least one RHEL-family distribution.

## G. Important licensing point

This project contains AGPL-3.0 code. Before distributing a modified binary or offering the modified platform as a network service, obtain legal advice on the licence obligations and publish/provide the complete corresponding source as required. Do not remove upstream copyright notices or imply that the upstream code is proprietary to .exe Cybersecurity Solutions.
