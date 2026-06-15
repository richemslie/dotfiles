(provide 'programming-config)

;; These are defaults normally

;;
;;--- java ----------------------------------------------------------------------
;;

(setq java-mode-hook
      (lambda ()
		(setq-local indent-tabs-mode nil)
		(setq-local tab-width 4)
		(setq-local c-basic-offset 4)))

;;
;;--- C++ ----------------------------------------------------------------------
;;

(setq-default c-basic-offset 4)
(setq-default c-access-label 2)

(defconst my-cc-style
  '("gnu"
    (c-offsets-alist . ((access-label . [4])))))

(setq c-set-style 'my-cc-style)

;(c-set-offset 'inclass '++)
(c-set-offset 'access-label '-)

;;---  Some C stuff for switch statements
;;(setq c-set-offset access-label 2)
;;(c-set-offset 'access-label '-)

;; .h files are c++-mode
(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-mode))

;;
;;--- clang formatter ----------------------------------------------------------------------
;;

(use-package clang-format
  :config
  (global-set-key (kbd "C-c i") 'clang-format-region)
  (global-set-key (kbd "C-c u") 'clang-format-buffer))


;;
;;--- json ----------------------------------------------------------------------
;;

(add-hook 'json-mode-hook
          (lambda ()
            (make-local-variable 'js-indent-level)
            (setq js-indent-level 4)))


;;
;;--- python ----------------------------------------------------------------------
;;

;; :ensure nil - seems to be broken.... using melpa... for now... XXX
(use-package python-mode
  :ensure t
  ;;:hook (python-mode . lsp-deffered)
  :custom
  (python-shell-interpreter "python3"))


(defun rxe/newline-without-indent ()
  "Insert a newline without indentation."
  (interactive)
  (newline 1))

(add-hook 'python-mode-hook
          (lambda ()
            (local-set-key (kbd "M-RET") 'rxe/newline-without-indent)))

(add-hook 'python-mode-hook
	  (lambda ()
            (progn
              (electric-indent-mode -1)
              (local-set-key (kbd "M-RET") 'rxe/newline-without-indent)
	      (set (make-local-variable 'compile-command)
		   (concat " flake8 " (buffer-file-name))))))

(use-package pyvenv
  :config
  (pyvenv-mode 1))

; XXX these even used anywhere???
; '(py-dedent-keep-relative-column nil)
; '(py-indent-offset 4)

;;
;;--- pyel ----------------------------------------------------------------------
;;
;; XXX this was for pyel, I think this long deprecated... and not using it
;; (defun delete_newline (str)
;;   (replace-regexp-in-string "\n$" "" str) )

;; (defun run-pyel-command (s0 s1)
;;   (shell-command-to-string
;;    (concat "/usr/bin/env pyel "
;;            (shell-quote-argument s0)
;;            " "
;;            (shell-quote-argument s1))))

;; (defun do_pyel_stuff ()
;;   (interactive)
;;   (let ((fn_name (read-string "Fn: " ""))
;;         (s_line (buffer-substring-no-properties (line-beginning-position) (line-end-position))))
;;     (end-of-line)
;;     (newline)
;;     (insert (run-pyel-command fn_name s_line))))

;; (defun do_pyel_stuff2 ()
;;   (interactive)
;;   (let ((fn_name (read-string "Fn: " ""))
;;         (s_end (buffer-substring-no-properties (point) (line-end-position))))
;;     (insert (delete_newline (run-pyel-command fn_name s_end)))))

;; (global-set-key (kbd "C-;") 'do_pyel_stuff)
;; (global-set-key (kbd "C-:") 'do_pyel_stuff2)


;;--- slime / CL ---------------------------------------------------------------
;; (use-package slime
;;   :config
;;   (setq inferior-lisp-program "sbcl"))

;;(use-package slime
;;  :config
;;  (setq inferior-lisp-program "clisp"))


;;--- Nim ----------------------------------------------------------------------

(use-package nim-mode
  :config
  (setq nim-indent-offset 4)
  (setq nim-smie-indent-dedenters nil))


;;--- compile buffer -----------------------------------------------------------
;; add colours

(require 'ansi-color)
(defun colourise-compilation-buffer ()
  (let ((inhibit-read-only t))
    (ansi-color-apply-on-region (point-min) (point-max))))
(add-hook 'compilation-filter-hook 'colourise-compilation-buffer)

(use-package indent-guide)
(use-package highlight-indent-guides)
