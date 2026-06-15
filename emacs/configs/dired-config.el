(provide 'dired-config)

(setq dired-auto-revert-buffer 'dired-directory-changed-p)
(setq dired-listing-switches "-alhX")

;; dired related stuff

(require 'dired-x) ;; provides dired-omit-mode
(setq dired-omit-files "^\\..*$\\|__pycache__")

(add-hook 'dired-mode-hook (lambda () (dired-omit-mode)))
(define-key dired-mode-map (kbd "a") 'dired-omit-mode)

(use-package dired-subtree
  :bind (:map dired-mode-map
              ("<tab>" . dired-subtree-toggle)
              ("<C-tab>" . dired-subtree-cycle)))

(use-package peep-dired
  :defer t ; dont access dired-mode-map until 'peep-dired' is loaded
  :bind (:map dired-mode-map
              ("P" . peep-dired)))

(use-package diredfl
  :config (diredfl-global-mode))

;; works with !
(setq dired-guess-shell-alist-user
      '(("\\.pdf\\'" "okular")
        ("\\.\\(?:djvu\\|eps\\)\\'" "okular")
        ("\\.\\(?:jpg\\|jpeg\\|png\\|gif\\|xpm\\)\\'" "geeqie")
        ("\\.\\(?:xcf\\)\\'" "gimp")
        ("\\.csv\\'" "libreoffice")
        ("\\.tex\\'" "pdflatex" "latex")
        ("\\.\\(?:mp4\\|mkv\\|avi\\|flv\\|ogv\\)\\(?:\\.part\\)?\\'"
         "mpv")
        ("\\.\\(?:mp3\\|flac\\)\\'" "rhythmbox")
        ("\\.html?\\'" "librewolf")
        ("\\.cue?\\'" "audacious")))

; XXX not working
;(use-package dired-open
;  :ensure t
;  :bind (:map dired-mode-map
;              ("O" . dired-open-xdg)))

