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
;; KEYBOARD SHORTCUTS

;; --- Use hippie-expand instead of dabbrev-expand ---
(global-set-key (kbd "M-/") 'hippie-expand)

;; --- We don't need a freaking mouse wheel ---
(mouse-wheel-mode -1)
(global-set-key (kbd "<mouse-4>") 'ignore)
(global-set-key (kbd "<mouse-5>") 'ignore)
(global-set-key (kbd "<wheel-up>") 'ignore)
(global-set-key (kbd "<wheel-down>") 'ignore)

;; --- Caps_Lock - (via xmodmap) -> F13 -> Hyper ---
(global-set-key (kbd "<f13>") 'ignore)
(define-key key-translation-map (kbd "<f13>") 'event-apply-hyper-modifier)

(require 'windmove)
(windmove-default-keybindings 'hyper)
(require 'framemove)
(setq framemove-hook-into-windmove t)

(global-set-key (kbd "C-z") 'undo)

(global-set-key (kbd "C-<up>") (lambda () (interactive) (scroll-down 1)))
(global-set-key (kbd "C-<down>") (lambda () (interactive) (scroll-up 1)))
(global-set-key (kbd "C-<left>") (lambda () (interactive) (scroll-right 1)))
(global-set-key (kbd "C-<right>") (lambda () (interactive) (scroll-left 1)))

(global-set-key (kbd "M-<up>")
                (lambda () (interactive) (scroll-other-window-down 1)))
(global-set-key (kbd "M-<down>")
                (lambda () (interactive) (scroll-other-window 1)))

(global-set-key (kbd "<f12>") 'toggle-truncate-lines)

(global-set-key (kbd "C-<prior>")
                (lambda () (interactive) (move-to-window-line 0)))
(global-set-key (kbd "C-<next>")
                (lambda () (interactive) (move-to-window-line -1)))

(global-set-key (kbd "C-<tab>")
                (lambda (arg) "Insert TAB." (interactive "p") (insert-tab arg)))

;; https://www.emacswiki.org/emacs/SearchAtPoint#h5o-7
(global-set-key (kbd "M-b") (lambda (arg) "\
Move point to the previous position that is the beggining of a symbol."
                              (interactive "p") (forward-symbol (- arg))))
(global-set-key (kbd "M-f") 'forward-symbol)

(global-set-key (kbd "C-S-s") 'isearch-forward-symbol-at-point)

(global-set-key (kbd "C-c C-o") 'browse-url-at-point)

(global-set-key (kbd "M-]") 'goto-match-paren)

;; --- Show file corresponding to the buffer ---
(global-set-key (kbd "S-<f12>")
                (lambda () "Show current buffer file path."
                  (interactive)
                  (or (message buffer-file-name)
                      (message "This buffer is not a file!"))))

;; --- Reload buffer ---
(global-set-key (kbd "<f5>")
                (lambda () "Reload buffer from disk if modified."
                  (interactive)
                  (revert-buffer t (not (buffer-modified-p)) t)))

;; --- Symbol highlighting ---
(global-set-key (kbd "H-H") 'highlight-symbol-all-windows)
(global-set-key (kbd "H-h") 'highlight-symbol)

(global-set-key (kbd "H-U") 'unhighlight-symbol-all-windows)
(global-set-key (kbd "H-u") 'unhighlight-symbol)

(global-set-key (kbd "H-A") 'unhighlight-all-windows)
(global-set-key (kbd "H-a") 'unhighlight)

;; --- Frequently used files ---
(global-set-key (kbd "\e\ei") (lambda () (interactive) (find-file user-init-file)))
(global-set-key (kbd "\e\es") (lambda () (interactive) (switch-to-buffer "*scratch*")))
(global-set-key (kbd "\e\ee") (lambda () (interactive) (find-file (expand-file-name "experimental/experimental.el" user-emacs-directory))))

;; --- Insert key ---
;; I keep accidentally hitting that damn key
(global-set-key (kbd "<insert>") (lambda () (interactive) (overwrite-mode -1)))
(global-set-key (kbd "C-x <insert>") 'overwrite-mode)

;; --- Switch buffers ---
(global-set-key (kbd "H-b") 'switch-to-buffer)
(global-set-key (kbd "H-B") 'switch-to-buffer)

;; --- Kill buffers ---
(global-set-key (kbd "C-x k") 'kill-buffer)
(global-set-key (kbd "C-x K") 'kill-current-buffer)
(global-set-key (kbd "H-k") 'kill-buffer)
(global-set-key (kbd "H-K") 'kill-current-buffer)

;; -- Never kill *scratch* or *Messages* --
(with-current-buffer "*scratch*"
  (emacs-lock-mode 'kill))
(with-current-buffer "*Messages*"
  (emacs-lock-mode 'kill))

;; --- find/save/exit ---
(global-set-key (kbd "H-s") 'save-buffer)
(global-set-key (kbd "H-f") 'find-file)
(global-set-key (kbd "H-Q") 'save-buffers-kill-terminal)

;; -- frames/windows --
(unless (string= (getenv "WINDOW_MANAGER") "emacs")
  (global-set-key (kbd "H-n") 'make-frame-command))
(global-set-key (kbd "H-0")
                (lambda () "Delete window or delete frame if there is only one window."
                  (interactive)
                  (if (one-window-p)
                      (if (string= (getenv "WINDOW_MANAGER") "emacs")
                          (message "Refusing to delete the last window")
                        (delete-frame))
                    (delete-window))))
(global-set-key (kbd "H-1") 'delete-other-windows)
(global-set-key (kbd "H-2") 'split-window-below)
(global-set-key (kbd "H-3") 'split-window-horizontally)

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

(setq which-key-idle-delay 3.0)         ; after a 3 seconds delay
(which-key-mode)                        ; show the possible following key bindings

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
  (set-face-attribute 'ansi-color-blue nil
                      :background "#87ceff"
                      :foreground "#87ceff")
  (set-face-attribute 'ansi-color-bright-blue nil
                      :background "#80aaff"
                      :foreground "#80aaff"))

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; DEFUNs

;; https://www.emacswiki.org/emacs/NavigatingParentheses
(defun goto-match-paren ()
  "Go to the matching parenthesis if on parenthesis.
Else go to the opening parenthesis one level up."
  (interactive)
  (cond ((looking-at "\\s\(") (forward-list 1))
        (t
         (backward-char 1)
         (cond ((looking-at "\\s\)")
                (forward-char 1) (backward-list 1))
               (t
                (while (not (looking-at "\\s("))
                  (backward-char 1)
                  (cond ((looking-at "\\s\)")
                         (message "->> )")
                         (forward-char 1)
                         (backward-list 1)
                         (backward-char 1)))
                  ))))))

;; http://emacsblog.org/2007/01/17/indent-whole-buffer/
;; indent whole buffer, remove trailing spaces
(defun iwb ()
  "Indent whole buffer."
  (interactive)
  (delete-trailing-whitespace)
  (indent-region (point-min) (point-max) nil)
  (untabify (point-min) (point-max)))

;; --- Symbol highlighting ---
(require 'hi-lock)

(defun unhighlight ()
  "Unhighlight all."
  (interactive)
  (unhighlight-regexp t))

(defun unhighlight-all-windows ()
  "Unhighlight all in all windows."
  (interactive)
  (save-selected-window
    (cl-dolist (x (window-list))
      (select-window x)
      (unhighlight-regexp t))))

(defun highlight-symbol ()
  "Highlight symbol at point."
  (interactive)
  (let* ((regexp (hi-lock-regexp-okay (find-tag-default-as-symbol-regexp)))
         (hi-lock-auto-select-face t)
         (face (hi-lock-read-face-name)))
    (highlight-regexp regexp face)))

(defun unhighlight-symbol ()
  "Unhighlight symbol at point."
  (interactive)
  (let ((regexp (hi-lock-regexp-okay (find-tag-default-as-symbol-regexp))))
    (unhighlight-regexp regexp)))

(defun highlight-symbol-all-windows ()
  "Highlight symbol at point in all windows."
  (interactive)
  (let* ((regexp (hi-lock-regexp-okay (find-tag-default-as-symbol-regexp)))
         (hi-lock-auto-select-face t)
         (face (hi-lock-read-face-name)))
    (save-selected-window
      (cl-dolist (x (window-list))
        (select-window x)
        (highlight-regexp regexp face)))))

(defun unhighlight-symbol-all-windows ()
  "Highlight symbol at point in all windows."
  (interactive)
  (let ((regexp (hi-lock-regexp-okay (find-tag-default-as-symbol-regexp))))
    (save-selected-window
      (cl-dolist (x (window-list))
        (select-window x)
        (unhighlight-regexp regexp)))))

;; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; PACKAGES

(require 'package)

(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

(setq package-archive-priorities
      '(("gnu"    . 10)
        ("nongnu" . 5)
        ("melpa"  . 0)))

(require 'use-package)
(setq use-package-always-ensure nil)
(setq package-install-upgrade-built-in t)
(setq use-package-expand-minimally t)

;; It's Magit!
;; https://magit.vc/
(use-package magit
  :ensure t
  :bind (("C-x g"         . magit-status)
         ("H-m"           . magit-status)
         :map magit-hunk-section-map
         ("<return>"      . magit-diff-visit-file-other-window)
         ("<S-return>"    . magit-diff-visit-file)
         :map magit-mode-map
         ("<M-tab>"       . nil)
         :map magit-section-mode-map
         ("<M-tab>"       . nil))
  :config
  ;; https://docs.magit.vc/magit/FAQ-_002d-Issues-and-Errors.html#The-mode_002dline-information-isn_0027t-always-up_002dto_002ddate-1
  (setq auto-revert-check-vc-info t))

;; Vertico
;; https://github.com/minad/vertico
(use-package vertico
  :ensure t
  :custom
  (vertico-count 20)                    ; Show more candidates
  :init
  (vertico-mode))

;; Orderless
;; https://github.com/oantolin/orderless
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

;; Marginalia
;; https://github.com/minad/marginalia
(use-package marginalia
  :ensure t
  :bind (
         :map minibuffer-local-map
         ("M-A" . marginalia-cycle))
  :init
  (marginalia-mode))

;; Consult
;; https://github.com/minad/consult
(use-package consult
  :ensure t
  :bind (("M-g f"   . consult-flymake)
         ("M-g M-f" . consult-flymake)
         ("M-g g"   . consult-goto-line)
         ("M-g M-g" . consult-goto-line)
         ("M-s M-g" . consult-grep)
         ("M-s M-f" . consult-find)
         ("M-s M-o" . consult-outline)
         ("M-s M-l" . consult-line)
         ("M-s M-b" . consult-buffer)
         ("M-s M-y" . consult-yank-from-kill-ring)
         ("C-x b"   . consult-buffer)
         ("C-x B"   . switch-to-buffer)
         ("H-b"     . consult-buffer)
         ("H-B"     . switch-to-buffer))
  :config
  (consult-customize
   consult-buffer :preview-key nil)
  (setq consult-narrow-key "<")
  (keymap-set consult-narrow-map (concat consult-narrow-key " ?") #'consult-narrow-help))

;; Nerd-icons
;; https://github.com/rainstormstudio/nerd-icons.el
;; https://www.nerdfonts.com/
(use-package nerd-icons
  :ensure t
  ;; :config
  ;; The Nerd Font you want to use in GUI
  ;; https://www.nerdfonts.com/
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  ;; (setq nerd-icons-font-family "Symbols Nerd Font Mono")
  )

;; Minions
;; https://github.com/tarsius/minions
(use-package minions
  :ensure t
  :custom
  (minions-mode-line-lighter "  ")
  (minions-mode-line-delimiters '("" . ""))
  (minions-prominent-modes '(flymake-mode))
  :config
  (minions-mode))

;; Flymake
;; https://www.gnu.org/software/emacs/manual/html_mono/flymake.html
(add-to-list 'elisp-flymake-byte-compile-load-path (expand-file-name "lisp" user-emacs-directory))
(with-eval-after-load 'flymake
  (setq python-flymake-command '("pyflakes"))
  (setq flymake-mode-line-lighter "")
  (define-key flymake-mode-map (kbd "M-n") 'flymake-goto-next-error)
  (define-key flymake-mode-map (kbd "M-p") 'flymake-goto-prev-error))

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
