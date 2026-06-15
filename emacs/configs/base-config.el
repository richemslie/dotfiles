;;
;;--- library code first - from blais 2008 ----------------------------------------------------------------------
;;

(provide 'base-config)

(defun blais-string-rstrip (str)
  "Strips the whitespace at the end of string STR."
  (string-match "[ \t\n]*\\'" str)
  (substring str 0 (match-beginning 0)))

;;
;;--- set the hostname ----------------------------------------------------------------------
;;

(setq rxe/hostname (blais-string-rstrip (shell-command-to-string "hostname")))

;;
;;--- high level config ----------------------------------------------------------------------
;;

(setq initial-scratch-message (concat ";; Hello World " rxe/hostname "\n"
                                      ";; Loading base @ " user-emacs-directory "\n"))

;; Disable gui fluff

(setq blink-cursor-mode nil)
(setq visible-bell t)

; Disable bell sound
;; XXX ? (setq ring-bell-function 'ignore)

; This is actually the default, which I like best
(setq-default cursor-type t)

;; window title: the buffer name
(setq-default frame-title-format '("%b"))

;; Show trailing whitespace (this is a buffer variable) & fill-column

;; rather than setq for everything, just use the parent modes
(defun rxe-setq-defaults ()
  "Enable `show-trailing-whitespace' in the current buffer."
  (setq show-trailing-whitespace t)
  (setq fill-column 99))

(add-hook 'text-mode-hook 'rxe-setq-defaults)
(add-hook 'prog-mode-hook 'rxe-setq-defaults)

;;--- And start scratch in same mode
(setq initial-major-mode 'text-mode)

;;--- Enable multiple levels in minibuffer, c-] quits one level
(setq enable-recursive-minibuffers nil)

;;--- Do present a default directory when loading files...

;; This is default anyway, but I tried turning it off and it can become a real headache (comment
;; from the 1990s !)
(setq insert-default-directory t)

;;--- Set undo limits
(setq undo-limit 50000)
(setq undo-strong-limit 100000)

;;--- Scroll one line at time
(setq scroll-step 1)

;;--- Turn off the stupid idea of modifying the file - if you scroll past the end
(setq next-line-add-newlines 'nil)

;; Save whatever’s in the current (system) clipboard before
;; replacing it with the Emacs’ text.
(setq select-enable-clipboard t)
(setq save-interprogram-paste-before-kill t)

; When at the beginning of the line, delete line, not empty the line
(setq kill-whole-line t)

;; Selected text will be overwritten when you start typin
(delete-selection-mode 1)

;; allow files up to 50MB
(setq large-file-warning-threshold 52428800)

; y-or-n-p makes answering questions faster
(fset 'yes-or-no-p 'y-or-n-p)

; Auto-update buffer if file has changed on disk
(global-auto-revert-mode t)

;;--- apparently this is enough to stop emacs from inserting tabs
(setq-default indent-tabs-mode nil)

;;--- enable these 'advanced' features (XXX how to look up help on these?)
(put 'narrow-to-region 'disabled nil)
(put 'scroll-left 'disabled nil)
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
(put 'set-goal-column 'disabled nil)

;;--- Key Mappings magic begin/end --------------------------------------------------------------

(defun rxe/beginning-of-buffer ()
  (interactive)
  (let ((a (point)))
    (cond ((equal a (point-min)) (goto-char rxe/beginning-of-buffer))
          ('t (setq rxe/beginning-of-buffer a) (beginning-of-buffer)))))

(defun rxe/beginning-of-line-then-home ()
  "Goto beginning of line.  If already there, go to beginning of buffer."
  (interactive)
  (let ((a (point))
        (line-begin (save-excursion (beginning-of-line) (point))))
    (if (equal a line-begin) (rxe/beginning-of-buffer)
        (beginning-of-line))))

(defun rxe/end-of-buffer ()
  (interactive)
  (let ((a (point)))
    (cond ((equal a (point-max)) (goto-char rxe/end-of-buffer))
          ('t (setq rxe/end-of-buffer a) (end-of-buffer)))))

(defun rxe/end-of-line-then-end ()
  "Goto end of line.  If already there, go to end of buffer."
  (interactive)
  (let ((a (point))
        (line-end (save-excursion (end-of-line) (point))))
    (if (equal a line-end) (rxe/end-of-buffer)
        (end-of-line))))

(defvar rxe/custom-keys-mode-map (make-keymap) "custom-keys-mode keymap.")


;;Warning: Use keywords rather than deprecated positional arguments to `define-minor-mode'

(define-minor-mode rxe/custom-keys-mode
  "A minor mode so that my key settings override annoying major modes."
  :init-value nil :lighter "rxe-keys" :keymap 'rxe/custom-keys-mode-map)

(rxe/custom-keys-mode 1)

(defadvice load (after give-my-keybindings-priority)
  "Try to ensure that my keybindings always have priority."
  (if (not (eq (car (car minor-mode-map-alist)) 'rxe/custom-keys-mode))
      (let ((mykeys (assq 'rxe/custom-keys-mode minor-mode-map-alist)))
        (assq-delete-all 'rxe/custom-keys-mode minor-mode-map-alist)
        (add-to-list 'minor-mode-map-alist mykeys))))
(ad-activate 'load)

;;--- Key mappings other --------------------------------------------------------------

(defun rxe/yank_is_q ()
  (interactive)
  (message "yank is meta-q"))

(defun rxe/turned-off-exit ()
  "Exit turned off"
  (interactive)
  (message "Exit turned off - use command 'kill-emacs'"))


(defun rxe/mapping ()

  (define-key rxe/custom-keys-mode-map (kbd "\C-q") 'rxe/end-of-line-then-end)
  (define-key rxe/custom-keys-mode-map (kbd "\C-a") 'rxe/beginning-of-line-then-home)
  (define-key rxe/custom-keys-mode-map (kbd "\C-e") 'copy-region-as-kill)

  (global-set-key "\C-q" 'rxe/end-of-line-then-end)
  (global-set-key "\C-a" 'rxe/beginning-of-line-then-home)

  ;; note this was end of line
  (global-set-key "\C-e" 'copy-region-as-kill)

  ; Standard

  ;; these are weird, setting them here does something kind of sane
  (global-set-key [C-next] (lambda () (interactive) (scroll-up 4)))
  (global-set-key [C-prior] (lambda () (interactive) (scroll-down 4)))

  ;; replacing
  (global-set-key "\C-z" 'undo)
  (global-set-key "\C-v" 'yank)

  ; Extremely annoying "lower"ing window to something useful
  (global-set-key "\C-x\C-z" 'other-window)

  ;; this was other-window.  Unset it for now
  (global-unset-key "\C-x\o")

  ; Other usefuls
  (global-set-key "`" 'dabbrev-expand)
  (global-set-key (kbd "C-'") (lambda () (interactive) (insert "`")))
  (global-set-key (kbd "C-`") (lambda () (interactive) (insert "`")))

  (global-set-key "\C-x\C-y" 'rxe/yank_is_q)

  ; why isnt there a default binding for this?
  (global-set-key (kbd "C-x C-a") 'call-last-kbd-macro)

  (when window-system
    (global-set-key "\C-x\C-c" 'rxe/turned-off-exit))

  (message "rxe/mapping done"))



;;----------------------------------
;; set backup and auto save locations
;;-----------------------------------

(setq backup-directory-alist `(("." . ,(expand-file-name "tmp/backups/" user-emacs-directory))))

(make-directory (expand-file-name "tmp/auto-saves/" user-emacs-directory) t)

(setq auto-save-list-file-prefix (expand-file-name "tmp/auto-saves/sessions/" user-emacs-directory)
      auto-save-file-name-transforms `((".*" ,(expand-file-name "tmp/auto-saves/" user-emacs-directory) t)))
