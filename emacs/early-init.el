;;; early-init.el

(setq gc-cons-threshold most-positive-fixnum)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 16 1024 1024))))

(setq package-enable-at-startup nil)

(push '(menu-bar-lines . 0)       default-frame-alist)
(push '(tool-bar-lines . 0)       default-frame-alist)
(push '(vertical-scroll-bars)     default-frame-alist)
(setq inhibit-startup-screen t
      frame-inhibit-implied-resize t)

(push '(background-color . "#181818") default-frame-alist)
(push '(foreground-color . "#e4e4ef") default-frame-alist)

;;; early-init.el ends here
