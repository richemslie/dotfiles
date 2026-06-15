(provide 'org-config)

;;------------------------------------------------------------------------------
;; ensure doom-themes is installed, required below
;;------------------------------------------------------------------------------

(use-package doom-themes)


;;------------------------------------------------------------------------------
;; cosmetic: faces
;;------------------------------------------------------------------------------

(defun rxe/org-font-setup ()
  ;; Replace list hyphen with dot
  (font-lock-add-keywords 'org-mode
                          '(("^ *\\([-]\\) "
                             (0 (prog1 () (compose-region (match-beginning 1) (match-end 1) "•"))))))

  ;; Set faces for heading levels
  (dolist (face '((org-level-1 . 1.5)
                  (org-level-2 . 1.3)
                  (org-level-3 . 1.25)
                  (org-level-4 . 1.15)
                  (org-level-5 . 1.05)
                  (org-level-6 . 1.0)
                  (org-level-7 . 1.0)
                  (org-level-8 . 1.0)))
;;    (set-face-attribute (car face) nil :font "Cantarell" :weight 'regular :height (cdr face)))
    (set-face-attribute (car face) nil :height (cdr face)))

  ;; Ensure that anything that should be fixed-pitch in Org files appears that way
  (set-face-attribute 'org-block nil :foreground nil :inherit 'fixed-pitch)
  (set-face-attribute 'org-code nil   :inherit '(shadow fixed-pitch))
  (set-face-attribute 'org-table nil   :inherit '(shadow fixed-pitch))
  (set-face-attribute 'org-verbatim nil :inherit '(shadow fixed-pitch))
  (set-face-attribute 'org-special-keyword nil :inherit '(font-lock-comment-face fixed-pitch))
  (set-face-attribute 'org-meta-line nil :inherit '(font-lock-comment-face fixed-pitch))
  (set-face-attribute 'org-checkbox nil :inherit 'fixed-pitch)
  (set-face-attribute 'org-ellipsis nil :underline nil)
  (set-face-attribute 'org-todo nil :foreground "#CC9393" :underline t :weight 'bold)
  (set-face-attribute 'org-done nil :foreground "#AFD8AF" :underline t :weight 'semilight))

(defun rxe/org-my-colours ()
  (require 'doom-themes)

  ; yuk code, but just playing around
  (let* ((d1 (lambda (x) (doom-lighten "#DFAF8F" x)))
         (d2 (lambda (x) (doom-lighten "#BFEBBF" x)))
         (all `((org-level-1 ,(funcall d1 0.2))
                (org-level-2 ,(funcall d2 0.2))
                (org-level-3 ,(funcall d1 0.4))
                (org-level-4 ,(funcall d2 0.4))
                (org-level-5 ,(funcall d1 0.6))
                (org-level-6 ,(funcall d2 0.6))
                (org-level-7 ,(funcall d1 0.8))
                (org-level-8 ,(funcall d2 0.8)))))
    (dolist (face all)
      (set-face-attribute (car face) nil :foreground (nth 1 face)))))

(use-package org
  :config
  (setq org-ellipsis " ▾")
  (rxe/org-font-setup)
  (rxe/org-my-colours))

; XXX nice idea, looks terrible
;(add-hook 'org-mode-hook (lambda ()
;   "Beautify Org Checkbox Symbol"
;   (push '("[ ]" .  "☐") prettify-symbols-alist)
;   (push '("[X]" . "☑" ) prettify-symbols-alist)
;   (push '("[-]" . "❍" ) prettify-symbols-alist)
;   (prettify-symbols-mode)))


;;------------------------------------------------------------------------------------
;; cosmetics: superstar
;;------------------------------------------------------------------------------------

(use-package org-superstar)

(setq org-superstar-headline-bullets-list
      '("◉" "◈" "○" "▻"))

;; Stop cycling bullets to emphasize hierarchy of headlines.
(setq org-superstar-cycle-headline-bullets nil)

;; Hide away leading stars on terminal.
(setq org-superstar-leading-fallback ?\s)

(add-hook 'org-mode-hook (lambda () (org-superstar-mode 1)))

;;------------------------------------------------------------------------------------
;; cosmetics: priorities
;;------------------------------------------------------------------------------------

(setq org-highest-priority ?A)
(setq org-lowest-priority ?E)
(setq org-default-priority ?D)

(setq org-priority-start-cycle-with-default nil)

(setq org-priority-faces '((?A . (:foreground "red" :weight bold))
                           (?B . (:foreground "green" :weight bold))
                           (?C . (:foreground "cyan" :weight bold))
                           (?D . (:weight bold))
                           (?E . (:foreground "yellow" :weight bold))))

;; see github for doc
(use-package org-fancy-priorities
  :hook
  (org-mode . org-fancy-priorities-mode)
  :config
  (setq org-fancy-priorities-list '("⚠⚠⚠" "🌠" "👉" "." "☕☕☕")))


;;------------------------------------------------------------------------------------
;; basic config
;;------------------------------------------------------------------------------------

;; list of items that should be shown in agenda log mode
(setq org-agenda-log-mode-items '(closed))

;; Names for bookmarks automatically set by some Org commands (disabled)
(setq org-bookmark-names-plist nil)

;; When clocking add to drawer
(setq org-clock-into-drawer t)

;; The hour when your day really ends. That is cause I can stay up late.
(setq org-extend-today-until 4)

;; Additional indentation for sub-items in a list.
(setq org-list-indent-offset 2)

;; Information to record when a task moves to the DONE state.
(setq org-log-done 'time)

;; Insert state change notes and time stamps into a drawer.
(setq org-log-into-drawer t)

;; shift cursor works for timestamps, but disable TODO / priority
(setq org-support-shift-select 'always)

;; Non-nil means on links RET will follow the link.
(setq org-return-follows-link nil)

;; when repeating, return to TODO state
(setq org-todo-repeat-to-state "TODO")

;; ensure auto fill is enabled
(add-hook 'org-mode-hook 'turn-on-auto-fill)

;; not sure what this, but needed it when going up to 28.x
(setq org-adapt-indentation t)

;;------------------------------------------------------------------------------------
;; helpers
;;------------------------------------------------------------------------------------

(require 'org)

(defun rxe/org-level2 ()
  (interactive)
  (org-content 2))

(define-key org-mode-map (kbd "C-<tab>") 'rxe/org-level2)

(define-key org-mode-map (kbd "M-n")
  (lambda ()
    (interactive)
    (org-toggle-checkbox '(4))
    (end-of-line)))

(defun rxe/org-indent-region (start end)
  (interactive "r")
  (save-excursion
    (save-excursion
      (org-indent-region start end))
    (save-excursion
      (org-fill-paragraph))))

(define-key org-mode-map (kbd "C-c q") 'rxe/org-indent-region)
(define-key org-mode-map (kbd "M-o") 'org-toggle-narrow-to-subtree)

;;------------------------------------------------------------------------------------
;; todo states
;;------------------------------------------------------------------------------------

(setq org-todo-keywords
      '((sequence "APPOINT(a!)" "TODO(t!)" "NEXT(n!)" "WAITING(w!)" "|"
                  "DONE(d@/!)" "CANCELLED(c@/!)")
        (sequence "PROJ(p!)" "IDEA(i!)" "|"
                  "ABANDONED(x@/!)" "FINISHED(f@/!)")))

;;------------------------------------------------------------------------------------
;; agenda
;;------------------------------------------------------------------------------------

;; agenda tweaks
(require 'org-agenda)
(setq org-agenda-show-future-repeats nil)
(setq org-agenda-repeating-timestamp-show-all nil)
(setq org-agenda-skip-deadline-if-done t)
(setq org-agenda-skip-timestamp-if-done t)
(setq org-agenda-start-on-weekday 0)

(setq rxe/agenda-directories '("~/working/org/ongoing"))
(defun rxe/refresh-agenda-files ()
  (interactive)
  (let* ((walk-files (car (mapcar
	                   (lambda (directory)
		             (directory-files-recursively
		              directory org-agenda-file-regexp))
                           rxe/agenda-directories)))
         (filtered-files (cl-remove-if (lambda (x) (or (string-match "memento" x)
                                                       (string-match "archive" x)))
                                       walk-files)))
    (pp filtered-files)
    (setq org-agenda-files filtered-files)))


  
(rxe/refresh-agenda-files)

(setq org-agenda-custom-commands
      '(("x" "all todos" todo "NEXT|TODO|WAITING|APPOINT"
         ((org-agenda-sorting-strategy '(priority-down))))

        ("p" . "Priorities")
        ("pn" "NEXT items" todo "NEXT")
        ("pa" "A items" tags-todo "+PRIORITY=\"A\"")
        ("pb" "B items" tags-todo "+PRIORITY=\"B\"")
        ("pc" "C items" tags-todo "+PRIORITY=\"C\"")
        ;; ...other commands here
        ("r" "projects" todo "PROJ"
         ((org-agenda-sorting-strategy '(priority-down))))
        ("c" "archive tasks" todo "CANCELLED|DONE|ABANDONED|FINISHED"
         ((org-agenda-files org-agenda-files)))))

(setq org-capture-templates
      '(("t" "Simple Todo" entry (file+headline "~/working/org/ongoing/inbox.org" "refile / todo")
         "* your todo here%?\n")
        ("d" "DuckDuck Go" entry (file+headline "~/working/org/ongoing/inbox.org" "Lazy online search")
         "* search online for: %?\n")))

;; XXX this was only used from tasks.org
;;(setq org-archive-location "~/working/org/archive/done.org::datetree/* From %s")
(setq org-archive-location "::* COMMENT archive")

;;------------------------------------------------------------------------------------
;; tags
;;------------------------------------------------------------------------------------

(setq org-use-tag-inheritance t)

;;------------------------------------------------------------------------------------
;; structure templates
;;------------------------------------------------------------------------------------


;; XXX must be a better way??
(push '("el" . "src elisp") org-structure-template-alist)
(push '("cl" . "src lisp") org-structure-template-alist)
(push '("js" . "src js") org-structure-template-alist)
(push '("n" . "src nim") org-structure-template-alist)
(push '("b" . "src bash") org-structure-template-alist)
(push '("p" . "src python") org-structure-template-alist)
(push '("cc" . "src C") org-structure-template-alist)

;; required for structure templates?
(require 'org-tempo)


;;------------------------------------------------------------------------------------
;; babel
;;------------------------------------------------------------------------------------

(use-package ob-nim)


(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)
   (python . t)
   (lisp . t)
   (C . t)
   (js . t)
   (shell . t)
   (nim . t)))


;; no confirmation
(setq org-confirm-babel-evaluate nil)

;; syntax highlighting / fontify code in code blocks.
(setq org-src-fontify-natively t)

