# Tap Homebrew de holographe

## WebMagnet

Copier un site web entier et le lire sans Internet : application et commande pour macOS ([dépôt du projet](https://github.com/holographe/WebMagnet)). Il faut Xcode 26 ou plus récent.

```sh
brew install holographe/tap/webmagnet
```

Mettre à jour : `brew upgrade webmagnet`

Désinstaller : `brew uninstall webmagnet`. Les copies et les réglages restent.

## audit-code-complet

Skill d'audit de code pour Claude Code et Vibe (macOS) : [dépôt du projet](https://github.com/holographe/Audit-code-complet).

```sh
brew install holographe/tap/audit-code-complet
```

Homebrew affiche ensuite la commande qui relie le skill à Claude Code ou à Vibe.

Mettre à jour : `brew upgrade audit-code-complet`

Désinstaller : `brew uninstall audit-code-complet`, puis supprimer le lien `audit-code-complet` dans `~/.claude/skills` ou `~/.vibe/skills`.
