(provide 'ui-config)

;;
;; Font Configuration ----------------------------------------------------------
;;

;; XXX default sizes for computers other than spot2 (ie laptop)
;; condor:  :height 150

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

;;
;;--- minions ----------------------------------------------------------------------
;; switched to doom mode line
;;
;; modeline stuff... maybe own file??? XXX

;; (use-package minions
;;   :config
;;   (setq minions-mode-line-delimiters '("" . ""))
;;   (setq minions-mode-line-lighter "₪")
;;   (minions-mode))

;; (setq rxe/mode-line-format
;;       '("%e" mode-line-front-space mode-line-mule-info mode-line-client mode-line-modified
;;         mode-44line-remote mode-line-frame-identification mode-line-buffer-identification "   "
;;         mode-line-position "  " minions-mode-line-modes mode-line-misc-info mode-line-end-spaces))

;; (setq-default mode-line-format rxe/mode-line-format)


;; note doom-modeline does not use all-the-icons anymore
;;(use-package all-the-icons)
;; M-x all-the-icons-install-fonts

(use-package nerd-icons)
;; M-x nerd-icons-install-fonts

(use-package doom-modeline
  :init
  (doom-modeline-mode 1))

;;
;;--- spot2 specific ----------------------------------------------------------------------
;;

(when (string-equal rxe/hostname "spot2")
  ;; set the window size (frame)
  (when window-system (set-frame-size (selected-frame) 200 50)))
;;
;;--- condor specific ----------------------------------------------------------------------
;;

;; (when (string-equal rxe/hostname "condor")
;;   (when window-system
;;      (toggle-frame-maximized)))


