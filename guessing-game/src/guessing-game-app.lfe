(defmodule guessing-game-app
  (behaviour application)
  ;; app implementation
  (export
   (start 2)
   (stop 1)))

;;; --------------------------
;;; application implementation
;;; --------------------------

(defun start (_type _args)
  (logger:set_application_level 'guessing-game 'all)
  (logger:info "Starting guessing-game application ...")
  (guessing-game-sup:start_link))

(defun stop (_state)
  (guessing-game-sup:stop)
  'ok)
