;;; init.el --- ponto de entrada -*- lexical-binding: t; -*-

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'packages)
(require 'ui)
(require 'keybinds)

(when (file-exists-p custom-file)
  (load custom-file))

;;; init.el ends here
