(provide 'package-config)

;; packages
(require 'package)

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("org" . "https://orgmode.org/elpa/")
                         ("elpa" . "https://elpa.gnu.org/packages/")))

(unless package--initialized
  (package-initialize))

(unless package-archive-contents
  (package-refresh-contents))

;;; Setup use-package
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)

;; by default, rather adding to each use-package instance
(setq use-package-always-ensure t)

;; add in try, basically a package extension
(use-package try)

;;--------------------------------------------------------------------------------
;; quelpa
;;--------------------------------------------------------------------------------

;; (unless (package-installed-p 'quelpa)
;;   (with-temp-buffer
;;     (url-insert-file-contents "https://raw.githubusercontent.com/quelpa/quelpa/master/quelpa.el")
;;     (eval-buffer)
;;     (quelpa-self-upgrade)))

;; (quelpa
;;  '(quelpa-use-package
;;    :fetcher git
;;    :url "https://github.com/quelpa/quelpa-use-package.git"))
;; (require 'quelpa-use-package)
