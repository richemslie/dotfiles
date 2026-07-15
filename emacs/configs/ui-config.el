(provide 'ui-config)

;;
;; Font Configuration ----------------------------------------------------------
;;

;; good font, no italics
(set-face-attribute 'default nil :font "Fira Code" :height 135)

;; my old font, looks a bit basic for some characters... but generally good.
;;(set-face-attribute 'default nil :font "Hack" :height 110)

;; Set the fixed/variable pitch faces
(set-face-attribute 'fixed-pitch nil :font "Fira Code Retina" :height 140)
(set-face-attribute 'variable-pitch nil :font "Cantarell" :height 160 :weight 'regular)

;;
;;--- bling ----------------------------------------------------------------------
;; basically bling.  Not sure if it is useful or not, the linenumbers are in modeline anyway.
;;

(column-number-mode)

;;
;;--- these are line numbers down the side.  kind of just bling...
;;

(global-display-line-numbers-mode)

;; Disable line numbers for some modes
(dolist (mode '(org-mode-hook
                term-mode-hook
                shell-mode-hook
                eshell-mode-hook))
              (add-hook mode (lambda () (display-line-numbers-mode 0))))

;; gui breathing room
(set-fringe-mode 10)

;;
;;--- brackets ----------------------------------------------------------------------
;;

; Show closing parens by default
(setq show-paren-delay 0)
(show-paren-mode 1)

;;
;;--- ace-window ----------------------------------------------------------------------
;;

(use-package ace-window
  :init
  (progn
    (global-set-key [remap other-window] 'ace-window)
    (custom-set-faces
     '(aw-leading-char-face
       ((t (:inherit ace-jump-face-foreground :height 3.0)))))))


;;
;;--- which-key ----------------------------------------------------------------------
;;

(use-package which-key
  :init (which-key-mode)
  :diminish which-key-mode
  :config
  (setq which-key-idle-delay 0.3))

(use-package nerd-icons)
;; M-x nerd-icons-install-fonts

(use-package doom-modeline
  :init
  (doom-modeline-mode 1))

;;
;;--- machine-specific settings --------------------------------------------------------
;;
;; Load local UI overrides (frame size, font size, etc.) — not committed.
;; Copy local-ui.el.example to local-ui.el and customize.

(let ((local-ui (expand-file-name "local-ui.el" user-emacs-directory)))
  (when (file-exists-p local-ui)
    (load local-ui)))

