(provide 'switch-buffer-config)

;; ibuffer config

(setq ibuffer-saved-filter-groups
      '(("home"
         ;; these are at top, so can hide them
	 ("emacs" (or (name . "\*Help\*")
                      (name . "\*Completions\*")
                      (name . "\*Apropos\*")
                      (name . "\*scratch\*")
                      (name . "\*Messages\*")
                      (name . "\*info\*")))
         ("dired" (mode . dired-mode))
         ("myorg" (filename . "working/org"))
	 ("emacs-config" (filename . ".emacs.d"))
         ("working" (filename . "working"))
	 ("Org" (or (mode . org-mode)
		    (filename . "OrgMode"))))))


(add-hook 'ibuffer-mode-hook
	  #'(lambda ()
	      (ibuffer-switch-to-saved-filter-groups "home")))

;; Don't show filter groups if there are no buffers in that group
(setq ibuffer-show-empty-filter-groups nil)
(setq ibuffer-projectile-prefix "::")

(global-set-key (kbd "C-x C-b") 'ibuffer)
;;(global-set-key (kbd "C-x b") 'consult-buffer)
