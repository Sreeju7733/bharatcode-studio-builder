# BharatCode Studio Builder

Fork de VSCodium qui compile les binaires BharatCode Studio (`.dmg`, `.zip`, etc.) via
GitHub Actions, les publie sur [`bharatcode-studio/binaries`](https://github.com/bharatcode-studio/binaries/releases)
et met à jour [`bharatcode-studio/versions`](https://github.com/bharatcode-studio/versions).

## Installation / build local

Le chemin normal, c’est **GitHub Actions** (workflow `stable.yml`). Pour
rejouer en local :

```bash
git clone https://github.com/BharatCode-ai/bharatcode-studio-builder.git
cd bharatcode-studio-builder
nvm install   # Node 22.22.3, voir .nvmrc
nvm use
```

Les scripts d’entrée sont à la racine (`ci_check.sh`, `build.sh`, …).
Détail : [`docs/SCRIPTS.md`](docs/SCRIPTS.md). Un build complet clone le
dépôt BharatCode Studio et applique les patches VSCodium : prévoir du disque et du temps.

Les fichiers `.patch` enlèvent la télémétrie et redirigent les mises à jour
vers BharatCode Studio plutôt que VS Code.

## Notes

- For an extensive list of all the places we edited inside of this VSCodium fork, search "BharatCode Studio" and "bharatcode-studio". We also deleted some workflows we're not using in this VSCodium fork (insider-* and stable-spearhead).

- **Orchestrateur unique** : `.github/workflows/stable.yml` enchaîne un job `check`, un job `compile` (une seule compilation des sources), puis lance en parallèle les builds macOS, Linux (app), Windows et Linux REH. Tous les jobs plateforme, macOS compris, partent de l’artefact `vscode.tar.gz` du job `compile` : ils n’installent que les modules natifs de leur OS/arch (mis en cache, voir `scripts/lib/node_modules_cache.sh`), assemblent l’app et construisent le CLI (cache Rust). Évitez d’ajouter d’autres workflows avec les mêmes `on:` pour ne pas refaire `compile` trois fois sur chaque push.

- **Scripts shell** : points d’entrée à la racine (`ci_*.sh`, `build.sh`, …) ; bibliothèques et helpers dans [`scripts/`](scripts/) — voir [`docs/SCRIPTS.md`](docs/SCRIPTS.md).

- If you want to build and compile BharatCode Studio yourself, you just need to fork this repo and run the GitHub Workflows. If you want to handle auto updates too, just search for caps-sensitive "BharatCode Studio" and "bharatcode-studio" and replace them with your own repo.

## Rebasing
- We often need to rebase `bharatcode-studio` and `bharatcode-studio-builder` onto `vscode` and `vscodium` to keep our build pipeline working when deprecations happen, but this is pretty easy. All the changes we made in `bharatcode-studio/` are commented with the caps-sensitive word "BharatCode Studio" (except our images, which need to be done manually), so rebasing just involves copying the `vscode/` repo and searching "BharatCode Studio" to re-make all our changes. The same exact thing holds for copying the `vscodium/` repo onto this repo and searching "BharatCode Studio" and "bharatcode-studio" to keep our changes. Just make sure the vscode and vscodium versions align.
