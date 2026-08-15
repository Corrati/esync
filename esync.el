(defun sync-repo (directory message)
  "sync a single repo."
  (let ((default-directory directory))
    
    (unless (= (call-process "git" nil nil nil "add" ".") 0) 
      (error "git add failed on %s" directory))
    
    (unless (= (call-process "git" nil nil nil "commit" "-m" message) 0)
      (error "git commit failes on %s" directory))
    
    (unless (= (call-process "git" nil nil nil "push") 0)
      (error "git push failed on %s" directory))))

(defun esync-push (root)
  "sync recursively all repo"

  (interactive)
  (let ((files (directory-files root nil directory-files-no-dot-files-regexp))) ;Create a list containing all folder
    (dolist (dir files) ;Loop over list
      (let ((path (expand-file-name dir root)))
	 (when (file-directory-p path); If the path is a directory (not a file)
	   (let ((default-directory path)); change the default dir
	     (when (file-directory-p ".git")
	     ;;sync repo unless the repo doesn't exist
	       (with-temp-buffer
		 (call-process "git" nil t nil "status" "--porcelain")
		 (unless (= (buffer-size) 0)
		  (message "doing for %s" path)
		  (sync-repo 
		  path
		  (format-time-string "%d/%m/%Y %H:%M:%S"))))))
	   (esync-push path)))))) ;Sync the repo

(defun esync-pull ()
  (interactive)
  
  )
  
(esync-push "/Users/corrati/.config/emacs/")

;; for verify if directory exist (file-directory-p)


;; Known bug in esync-push if git add et commit worked but not push if we redo the command the repo will be seen as "clean"
