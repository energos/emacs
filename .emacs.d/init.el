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
;; PREFERENCES

(desktop-save-mode)                     ; restore desktop, except
(setq desktop-restore-frames nil)       ; for window and frame configuration
(savehist-mode)                         ; preserve minibuffer history
(recentf-mode)                          ; show recent files
(save-place-mode)                       ; remember last cursor position

(setq inhibit-startup-screen t)         ; disable 'splash screen'
(setq initial-buffer-choice t)          ; show *scratch* buffer at startup

(scroll-bar-mode -1)                    ; disable 'scrollbar'
(menu-bar-mode -1)                      ; disable 'menu'
(tool-bar-mode -1)                      ; disable 'tool-bar'
(tooltip-mode -1)                       ; disable 'tooltips'
(blink-cursor-mode -1)                  ; NON blinking cursor
(setq visible-cursor nil)               ; less annoying console cursor
(line-number-mode)                      ; display line number in 'mode-line'
(column-number-mode)                    ; display column number in 'mode-line'
(show-paren-mode)                       ; visualize matching parens

(setq frame-resize-pixelwise t)         ; pixel wise frame resize
(setq-default truncate-lines nil)       ; wrap lines longer than the window width
(setq truncate-partial-width-windows 40)        ; except in "narrow" windows

(winner-mode)                           ; undo/redo window configuration

(prefer-coding-system 'utf-8-unix)      ; UTF-8, no crlf, please
(defalias 'yes-or-no-p 'y-or-n-p)       ; ask for "y or n"
(setq confirm-nonexistent-file-or-buffer t)     ; confirm file/buffer creation
(setq large-file-warning-threshold 100000000)   ; big file warning

(setq scroll-step 1)                    ; one line vertical scroll
(setq scroll-preserve-screen-position t); keep cursor position on PgUp/PgDown,
(setq scroll-error-top-bottom t)        ; except on first and last pages
(setq hscroll-step 1)                   ; one character horizontal scroll,
(setq hscroll-margin 0)                 ; on window edges

;; --- ediff: no control frame, side by side windows ---
(setq ediff-window-setup-function 'ediff-setup-windows-plain)
(setq ediff-split-window-function 'split-window-horizontally)

;; --- Prefer horizontal split (side-by-side) ---
(setq split-width-threshold 128)
(setq split-height-threshold nil)

;; --- Enable some disabled commands ---
;; https://www.emacswiki.org/emacs/DisabledCommands
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
(put 'narrow-to-region 'disabled nil)

;; --- Do not expire passwords - DANGER! ---
(setq password-cache-expiry nil)
;; --- Do not save passwords ---
(setq auth-source-save-behavior nil)

;; --- Freaking TAB behaviour
(setq-default tab-always-indent 'complete)
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq backward-delete-char-untabify-method nil)

;; --- Initial message ---
(let ((command "fortune"))
  (if (executable-find command)
      (setq initial-scratch-message
            (let ((string "")
                  (list (split-string (shell-command-to-string (concat command " -a")) "\n")))
              (dolist (line list)
                (setq string (concat string
                                     ";;"
                                     (if (= 0 (length line)) "" "  ")
                                     line
                                     "\n")))
              string))))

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
