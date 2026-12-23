;; -*- lexical-binding: t; -*-

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Recovering from Emacs bankruptcy
;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; EARLY AREA 51

(let ((file (expand-file-name "experimental/experimental.0.el" user-emacs-directory)))
  (when (file-exists-p file)
    (load file)))

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; LOCAL FILES

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(add-to-list 'custom-theme-load-path (expand-file-name "themes" user-emacs-directory))

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; THEMES

(load-theme 'billw t)

;; Fix some annoyances
;; https://github.com/ozanmakes/emacs-afternoon-theme/issues/1
;; https://www.gonsie.com/blorg/modeline.html
;; https://www.colorhexa.com/181a26-to-3366aa
(let ((active   "#284673")
      (inactive "#1f2d47")
      (width    2))
  (set-face-attribute 'mode-line nil
                      :family 'unspecified
                      :foreground "white"
                      :background active
                      :box `(:line-width ,width :color ,active))
  (set-face-attribute 'mode-line-inactive nil
                      :foreground "white smoke"
                      :background inactive
                      :box `(:line-width ,width :color ,inactive)))
(set-face-attribute 'mode-line-buffer-id nil
                    :foreground 'unspecified
                    :background 'unspecified)
(set-face-attribute 'highlight nil
                    :background "#294F6E")
(with-eval-after-load 'ansi-color
  (message "=== ansi-color loaded by: ===")
  (set-face-attribute 'ansi-color-blue nil
                      :background "#87ceff"
                      :foreground "#87ceff")
  (set-face-attribute 'ansi-color-bright-blue nil
                      :background "#80aaff"
                      :foreground "#80aaff")
  (backtrace))

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; AREA 51

(let ((file (expand-file-name "experimental/experimental.el" user-emacs-directory)))
  (when (file-exists-p file)
    (load file)))

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; CUSTOMIZE
;; Keep this file free from customize data

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(unless (file-exists-p custom-file)
  (with-temp-buffer (write-file custom-file)))
(load custom-file)
