# Bienvenu dans les fichiers du point

## Installer les package homebrew
```bash
brew bundle install
```

## Stow les fichiers du point
```bash
cd ~/dotfiles
stow zsh nvim tmux omniwm ghostty karabiner posting rex
```

## OmniWM
Gestionnaire de fenêtres (disposition Niri, colonnes défilantes). Config dans `omniwm/.config/omniwm/` :
- `settings.luau` : réglages (écart de 10, bordure orange de 6, fenêtres inactives assombries de 5 %, barre de workspaces intégrée (masquée en plein écran natif), workspaces 1–3 sur l'écran principal et 4–6 sur le secondaire, règles d'apps). La fenêtre Settings d'OmniWM réécrit ce fichier à travers le lien stow : relire le diff avant de committer.
- `init.luau` : raccourcis repris d'AeroSpace.

Premier lancement :
- Autoriser OmniWM dans Réglages Système > Confidentialité et sécurité > **Accessibilité** et **Surveillance de l'entrée** (nécessaire pour le mode service).
- Activer **Start at Login** dans OmniWM > Settings > General > Startup (non stocké dans les dotfiles, à refaire sur un nouveau Mac).
- La barre et la bordure intégrées remplacent SketchyBar et JankyBorders.

Raccourcis (Option = alt) :
- `alt+h/j/k/l` : focus ; `alt+shift+h/l` : déplacer la colonne ; `alt+shift+j/k` : déplacer dans la colonne ; `alt+shift+flèches` : joindre/sortir de la colonne.
- `alt+1..6` / `alt+shift+1..6` : aller au / envoyer vers le workspace (le focus suit) ; `alt+tab` : workspace précédent ; `alt+shift+tab` : envoyer le workspace sur l'écran suivant.
- `alt+/` : Niri ↔ Dwindle ; `alt+,` : colonne en onglets ; `alt+shift+-/=` : redimensionner de 50 ; `alt+ctrl+f` : flottant ; `alt+ctrl+shift+f` : plein écran.
- `alt+shift+;` : mode service (une touche) : `r` équilibrer, `f` flottant, `⌫` fermer les autres fenêtres du workspace, Échap pour sortir.
- Raccourcis OmniWM modifiés : fenêtre précédente `ctrl+alt+tab` (au lieu de `alt+tab`), changer de disposition `alt+/` (au lieu de `alt+shift+l`), onglets `alt+,` (au lieu de `alt+t`). Sans raccourci désormais : taille précédente (ex-`alt+,`), élargir la colonne (ex-`ctrl+alt+f`), hauteur de fenêtre (ex-`alt+shift+-/=`).
- La config se recharge toute seule à l'enregistrement.

## Archives
`archives/` contient les anciennes configs (AeroSpace, SketchyBar, JankyBorders), plus utilisées. Pour en restaurer une :
```bash
cd ~/dotfiles
stow -d archives -t ~ aerospace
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
