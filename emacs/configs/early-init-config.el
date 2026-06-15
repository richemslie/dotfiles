;; -*- lexical-binding: t -*-

(provide 'early-init-config)

(message "early-init.el : running @ '%s'" user-emacs-directory)

(defun rinit-gc-reduce ()
  (let ((rinit-gc-cons-threshold gc-cons-threshold)
        (rinit-gc-cons-percentage gc-cons-percentage))
    (setq gc-cons-threshold (* 50 1000 1000))
    (setq gc-cons-percentage 0.6)
    (add-hook 'after-init-hook #'(lambda ()
                                   ;; restore after startup
                                   (setq gc-cons-threshold rinit-gc-cons-threshold)
                                   (setq gc-cons-percentage rinit-gc-cons-percentage)))))

(rinit-gc-reduce)

;; Ensure custom is put into `custom-file` so that it's separate from the main init.el (done as early as possible)
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))


;; Disable the splash screen & scratch
(setq inhibit-splash-screen t)
(setq inhibit-startup-message t)


;; Disable gui fluff
(if (fboundp 'menu-bar-mode)
    (menu-bar-mode -1))
(if (fboundp 'tool-bar-mode)
    (tool-bar-mode -1))
(if (fboundp 'scroll-bar-mode)
    (scroll-bar-mode -1))
(if (fboundp 'tooltip-mode)
    (tooltip-mode -1))



;; Display time taken to start up Emacs
(add-hook 'emacs-startup-hook
          (lambda ()
            (message "Emacs ready in %s seconds with %d garbage collections."
                     (format "%.2f"
                             (float-time
                              (time-subtract after-init-time before-init-time)))
                     gcs-done)))
