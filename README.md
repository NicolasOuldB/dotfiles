# Bienvenu dans les fichiers du point

## Installer les package homebrew
```bash
brew bundle install
```

## Stow les fichiers du point
```bash
cd ~/dotfiles
stow zsh nvim tmux aerospace sketchybar jankyborders ghostty karabiner posting rex
```

## Rex
La config de Rex (`rex/.config/rex/init.lua`) remplace celles de Ghostty et tmux (gardées en secours).

- Préfixe tmux : `ctrl+b` (= Cmd+B physique, Karabiner inverse Cmd et Ctrl dans Rex). `ctrl+b ctrl+b` envoie `ctrl+b` au terminal, donc aussi à un tmux lancé dans Rex.
- `ctrl+b ?` affiche les raccourcis, `ctrl+b shift+r` entre en mode redimensionnement (`hjkl`, `=`, Échap).
- Recharger après une modification : `rex config reload` (ou `ctrl+b r`), puis vérifier avec `rex keymap`.
- Apparence (thème gruvbox-mat, police, curseur) : lancer **Apply Dotfiles Appearance** une fois depuis la palette (`ctrl+b :`).
- Pas d'équivalent dans Rex : `mouse-hide-while-typing` (Ghostty), la barre de statut et `renumber-windows` (tmux).
- Skill Rex pour Copilot (dans `~/.agents/skills/rex`) :
  ```bash
  rex skill setup --agent opencode
  ```

## Thème Zen
Installer le thème **Gruvbox** depuis le magasin de thèmes de Zen (Zen Mods).
