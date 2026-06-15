;; Just an minimal example use simple load.

(rinit-load-config 'base)

;; enable my mappings
(rxe/mapping)
(message "Done rxe/mapping")

(savehist-mode 1)

(if (not custom-enabled-themes)
    (load-theme 'misterioso t))

