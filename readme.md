# my public dotfiles

Personal dotfiles — currently focused on a modular Emacs configuration.

## Structure

```
.
└── emacs/
    ├── early-init.el          # Early init: sets load-path, GC tuning, disables splash
    ├── init_code.el           # Main init — loads all config modules, themes, and starts server
    ├── init_simple_1.el       # Minimal init example (base config + misterioso theme)
    ├── readme.org             # Emacs-specific readme
    └── configs/               # Modular configuration files
        ├── local-ui.el.example        # Template for machine-specific settings (copy to local-ui.el)
        ├── early-init-config.el        # GC reduction, custom-file, GUI fluff disable, startup timer
        ├── package-config.el           # Package repos (melpa, org, elpa), use-package setup
        ├── base-config.el              # Core settings: keybindings, undo, scroll, backups, hostname
        ├── ui-config.el                # Fonts, line numbers, parens, ace-window, which-key, doom-modeline
        ├── org-config.el               # Org-mode: faces, superstars, priorities, agenda, capture, babel
        ├── programming-config.el       # Java, C++, Python, Nim, clang-format, compile buffer colours
        ├── completion-vertico-config.el # Vertico + Orderless + Marginalia + Consult + Embark
        ├── bindings-config.el          # Hydra keybindings (window resizing, file finding, org, elisp)
        ├── dired-config.el             # Dired tweaks: subtree, peep-dired, diredfl, omit mode
        ├── miscell-packages-config.el  # Magit, Projectile, Helpful, Dumb-jump, Expand-region
        └── switch-buffer-config.el     # Ibuffer with custom filter groups
```

## Emacs Setup

The config uses a `rinit-load-config` helper (defined in `early-init.el`) to load each config module on demand. To try it out:

```bash
mkdir test_emacs
cd test_emacs
cp /path/to/dotfiles/emacs/early-init.el .
cp /path/to/dotfiles/emacs/init_code.el init.el
ln -s /path/to/dotfiles/emacs/configs/ rinit
emacs --init-directory .
```

Or use the minimal config:

```bash
cp /path/to/dotfiles/emacs/init_simple_1.el init.el
```

### Notable packages used

- **Completion:** Vertico, Orderless, Marginalia, Consult, Embark
- **UI:** Doom Modeline, Nerd Icons, Ace Window, Which-key
- **Org:** Org-superstar, Org-fancy-priorities, Doom themes, ob-nim
- **Programming:** clang-format, python-mode, pyvenv, nim-mode
- **Navigation:** Dumb-jump, Projectile, Expand-region
- **Utilities:** Magit, Helpful, Hydra (custom hydras for org, elisp, window resizing)
- **Dired:** dired-subtree, peep-dired, diredfl

### Custom highlights

- **Custom keybindings** in `base-config.el` — remaps `C-a`, `C-e`, `C-q`, `C-v`, `C-z` among others
- **Hydra menus** (`C-x z` or `<f4>` for top-level, `<f6>` for major-mode) — quick access to org commands, window resizing, snippet insertion
- **Machine-local settings** — copy `configs/local-ui.el.example` to `configs/local-ui.el` for per-machine overrides (frame size, fonts)
- **Org agenda** reads from `~/working/org/ongoing/` with todo keywords: TODO, NEXT, WAITING, APPOINT, PROJ, IDEA
