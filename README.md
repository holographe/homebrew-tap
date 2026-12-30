# Tap Homebrew de holographe

Ouvert à tous : aucun compte n'est nécessaire. / Open to everyone: no account needed.

| | | |
|---|---|---|
| **[WebMagnet](https://github.com/holographe/WebMagnet)** | Website downloader: save an entire site and read it offline (Mac app and command) | `brew install holographe/tap/webmagnet` |
| **[audit-code-complet](https://github.com/holographe/Audit-code-complet)** | Code audit skill for Claude Code and Vibe (in French) | `brew install holographe/tap/audit-code-complet` |

## WebMagnet

Aspirateur de sites web : enregistrer un site entier et le lire sans Internet, application et commande pour macOS ([dépôt du projet](https://github.com/holographe/WebMagnet)). Il faut Xcode 26 ou plus récent.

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

## Licence

[MIT](LICENSE) : les recettes de ce dépôt. Chaque outil a la sienne, dans son propre dépôt.
