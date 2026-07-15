(provide 'miscell-packages-config)

;;
;;--- magit ----------------------------------------------------------------------
;;

(use-package magit
  :custom
  (magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1))

(global-set-key (kbd "C-x g") 'magit-status)

;;
;;--- projectile ----------------------------------------------------------------------
;;

(use-package projectile
  :diminish
  projectile-mode
  :config
  (setq projectile-auto-discover nil)
  (projectile-mode)
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :init
  (setq projectile-project-search-path '("~/working/")
        projectile-switch-project-action #'projectile-dired))


;;
;;--- helpful ----------------------------------------------------------------------
;; better help!

(use-package helpful
  :bind
  ([remap describe-function] . helpful-callable)
  ([remap describe-command] . helpful-command)
  ([remap describe-variable] . helpful-variable)
  ([remap describe-key] . helpful-key))

(global-set-key (kbd "C-c C-d") #'helpful-at-point)

;;
;;--- Dumb-jump ----------------------------------------------------------------------
;;


(use-package dumb-jump
  :ensure t
  :custom
  (dumb-jump-prefer-searcher 'rg)
  (xref-show-definitions-function #'consult-xref)

  :bind (("M-g o" . dumb-jump-go-other-window)
         ("M-g j" . dumb-jump-go)
         ("M-g i" . dumb-jump-go-prompt)
         ("M-g x" . dumb-jump-go-prefer-external)
         ("M-g z" . dumb-jump-go-prefer-external-other-window))

  :config
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate))

;;
;;--- expand-region -----------------------------------------------------------

(use-package expand-region
  :config
  (global-set-key (kbd "C-SPC") 'er/expand-region))
