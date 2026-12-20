;;; ui.el --- aparência -*- lexical-binding: t; -*-

(add-to-list 'default-frame-alist '(font . "GoMono Nerd Font-14"))

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

(column-number-mode 1)
(show-paren-mode 1)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

(load-theme 'gruber-darker t)

(setq whitespace-style
      '(face tabs spaces trailing space-before-tab newline indentation
        empty space-after-tab space-mark tab-mark))

(defun my/setup-whitespace ()
  (whitespace-mode 1)
  (add-hook 'write-file-functions #'delete-trailing-whitespace nil t))

(add-hook 'prog-mode-hook     #'my/setup-whitespace)
(add-hook 'markdown-mode-hook #'my/setup-whitespace)

(setq warning-minimum-level :error)

(provide 'ui)
;;; ui.el ends here
