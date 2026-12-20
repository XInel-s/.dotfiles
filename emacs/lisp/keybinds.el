;;; keybinds.el --- atalhos globais -*- lexical-binding: t; -*-

;; smex no lugar do M-x
(global-set-key (kbd "M-x") #'smex)
(global-set-key (kbd "C-c C-c M-x") #'execute-extended-command)

;; magit
(global-set-key (kbd "C-c m s") #'magit-status)
(global-set-key (kbd "C-c m l") #'magit-log)

;; multiple cursors
(global-set-key (kbd "C-S-c C-S-c") #'mc/edit-lines)
(global-set-key (kbd "C->")         #'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         #'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<")     #'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        #'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         #'mc/skip-to-previous-like-this)

;; helm
(global-set-key (kbd "C-c h t")   #'helm-cmd-t)
(global-set-key (kbd "C-c h g g") #'helm-git-grep)
(global-set-key (kbd "C-c h f")   #'helm-find)
(global-set-key (kbd "C-c h r")   #'helm-recentf)

;; move lines
(global-set-key (kbd "M-p") #'move-text-up)
(global-set-key (kbd "M-n") #'move-text-down)

(provide 'keybinds)
;;; keybinds.el ends here
