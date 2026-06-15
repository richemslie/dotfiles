(provide 'bindings-config)

(use-package hydra)

(defhydra resize-windows (:color pink)
  "my first hydra!"
  ("]" enlarge-window)
  ("[" shrink-window)
  (">" enlarge-window-horizontally)
  ("<" shrink-window-horizontally)
  ("B" balance-windows)
  ("o" ace-window)
  ("q" nil "cancel" :color blue))

(defun rxe/inactive-timestamp ()
  (interactive)
  (org-time-stamp-inactive '(16)))

(defhydra dumb-jump-hydra (:color blue :columns 3)
    "Dumb Jump"
    ("j" dumb-jump-go "Go")
    ("o" dumb-jump-go-other-window "Other window")
    ("e" dumb-jump-go-prefer-external "Go external")
    ("x" dumb-jump-go-prefer-external-other-window "Go external other window")
    ("i" dumb-jump-go-prompt "Prompt")
    ("l" dumb-jump-quick-look "Quick look")
    ("b" dumb-jump-back "Back"))


(defhydra rxe/find-file (:color blue :columns 3)
  ;; yes default is project
  ("f" projectile-find-file "project file")

  ;; one character to right, normal behaviour
  ("g" find-file "find file old skool")

  ("d" dired-jump "used dired for directories")

  ("p" projectile-switch-project "switch project")

  ("r" consult-recent-file "recent file")

  ("e" consult-git-grep "grep"))

(global-set-key (kbd "C-x C-f") 'rxe/find-file/body)


(use-package major-mode-hydra
  :ensure t)


(pretty-hydra-define rxe/top-level-hydra
  (:color teal :quit-key "q")
  ("org - stuff"
   (("g" org-clock-goto "goto clock")
    ("s" rxe/agenda "super agenda")
    ("a" org-agenda "agenda")
    ("c" org-capture "capture")
    ("@" org-archive-subtree "archive item"))
   "other"
   (("y" yas-insert-snippet "select snippet")
    ("t" rxe/inactive-timestamp "timestamp")
    ("w" resize-windows/body "resize-windows"))))

(major-mode-hydra-define emacs-lisp-mode nil
  ("Eval"
   (("b" eval-buffer "buffer")
    ("e" eval-defun "defun")
    ("r" eval-region "region"))
   "REPL"
   (("I" ielm "ielm"))
   "Test"
   (("t" ert "prompt")
    ("T" (ert t) "all")
    ("F" (ert :failed) "failed"))
   "Doc"
   (("d" describe-foo-at-point "thing-at-pt")
    ("f" describe-function "function")
    ("v" describe-variable "variable")
    ("i" info-lookup-symbol "info lookup"))))

(major-mode-hydra-define org-mode nil
  ("Clock"
   (("i" org-clock-in "In")
    ("o" org-clock-out "Out")
    ("e" org-clock-modify-effort-estimate "Estimate")
    ("k" org-clock-cancel "Cancel"))

   "Display - org"
   (("2" rxe/org-level2 "expand level 2")
    ("d" org-clock-display "Clocking summary")
    ("r" org-clock-report "Clocking report table")
    ("c" org-columns "Column view")
    ("q" org-columns-quit "Quit column view"))

   "Miscell"
   (("a" org-add-note "add note/info to task")
    ("q" org-edit-src-code "edit codeblock"))))

;; whatever C-x z was, basically it is unbound
(global-unset-key (kbd "C-x z"))

(global-set-key (kbd "C-x z") 'rxe/top-level-hydra/body)
(global-set-key (kbd "<f4>") 'rxe/top-level-hydra/body)
(global-set-key (kbd "<f6>") 'major-mode-hydra)
