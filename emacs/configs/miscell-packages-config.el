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
;;--- eww ----------------------------------------------------------------------
;;
;; want default browser to still be firefox (XXX for now)
;;(setq browse-url-browser-function 'eww-browse-url)


;;--- smart/expand region -----------------------------------------------------------

(use-package expand-region
  :config
  (global-set-key (kbd "C-SPC") 'er/expand-region))

;;(use-package smart-region
;;  :config
;;  (global-set-key (kbd "C-SPC") 'smart-region))

;;
;;--- flycheck ----------------------------------------------------------------------
;;
;; ;; flycheck
;; (use-package flycheck
;;   :init (global-flycheck-mode))

;; (flycheck-define-checker proselint
;;   "A linter for prose."
;;   :command ("proselint" source-inplace)
;;   :error-patterns
;;   ((warning line-start (file-name) ":" line ":" column ": "
;;         (id (one-or-more (not (any " "))))
;;         (message) line-end))
;;   :modes (text-mode markdown-mode gfm-mode org-mode))


;;
;;--- eshell  ----------------------------------------------------------------------
;;

;; (use-package eshell-git-prompt)
;; (use-package eshell
;;   :config
;;   (eshell-git-prompt-use-theme 'powerline))

;; ;;
;; ;;--- yasnippet  ----------------------------------------------------------------------
;; ;;
;; (use-package yasnippet
;;   :ensure t
;;   :init
;;   (yas-global-mode 1)
;;   :config
;;   (add-to-list 'yas-snippet-dirs (locate-user-emacs-file "snippets")))

;; (define-key yas-minor-mode-map (kbd "<tab>") nil)
;; (define-key yas-minor-mode-map (kbd "TAB") nil)
;; (define-key yas-minor-mode-map (kbd "`") yas-maybe-expand)

;; ;;keys for navigation
;; (define-key yas-keymap [(tab)]       nil)
;; (define-key yas-keymap (kbd "TAB")   nil)
;; (define-key yas-keymap [(shift tab)] nil)
;; (define-key yas-keymap [backtab]     nil)
;; (define-key yas-keymap (kbd "`") 'yas-next-field-or-maybe-expand)
