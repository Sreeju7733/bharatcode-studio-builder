# BharatCode Studio Builder

Cross-platform CI builder (based on VSCodium) that compiles **BharatCode Studio** from [`Sreeju7733/bharatcode-studio`](https://github.com/Sreeju7733/bharatcode-studio) via GitHub Actions and publishes installers to [`Sreeju7733/bharatcode-studio/releases`](https://github.com/Sreeju7733/bharatcode-studio/releases).

## Build Targets

Running `.github/workflows/stable.yml` compiles once (`vscode.tar.gz`) and builds all platforms in parallel:

| Platform | Architectures | Formats |
| :--- | :--- | :--- |
| **Windows** | `x64`, `arm64` | `.exe` (User Setup), `.zip` (Portable) |
| **macOS** | `x64`, `arm64` | `.dmg`, `.zip` |
| **Linux** | `x64`, `arm64` | `.deb`, `.rpm`, `.tar.gz`, `.AppImage` (`x64`) |
| **Linux REH** | `x64`, `arm64` | Remote Extension Host `.tar.gz` |

## Packaging Manifests

- **Arch Linux (`pacman` / AUR):** [`packaging/aur/`](packaging/aur/) (`PKGBUILD`, `.SRCINFO`, `build-pacman-repo.sh`)
- **Debian/Ubuntu (`apt`) & Fedora/RHEL (`dnf`/`yum`/`zypper`):** [`packaging/linux-repo/README.md`](packaging/linux-repo/README.md)
- **macOS (`brew`):** [`packaging/homebrew/Casks/bharatcode-studio.rb`](packaging/homebrew/Casks/bharatcode-studio.rb)
- **Windows (`winget` / `scoop`):** [`packaging/winget/`](packaging/winget/), [`packaging/scoop/`](packaging/scoop/)

## Triggering a Release

1. Add a GitHub Personal Access Token (`repo` scope) as the repository secret **`STRONGER_GITHUB_TOKEN`** in **Settings → Secrets and variables → Actions** (needed so the builder can publish releases to `Sreeju7733/bharatcode-studio`).
2. Open **Actions → stable → Run workflow** (`main`).
   - `push` builds and uploads **Artifacts** only (`SHOULD_DEPLOY=no`).
   - `workflow_dispatch` (**Run workflow**) builds and publishes to **GitHub Releases** (`SHOULD_DEPLOY=yes`).

## Local Build

```bash
git clone https://github.com/Sreeju7733/bharatcode-studio-builder.git
cd bharatcode-studio-builder
nvm install   # Node 22.22.3, see .nvmrc
nvm use
```

Entry-point scripts are at the repo root (`ci_check.sh`, `build.sh`, `prepare_assets.sh`, `release.sh`). See [`docs/SCRIPTS.md`](docs/SCRIPTS.md) for details.
