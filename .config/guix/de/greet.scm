(define-module (de greet)
  #:use-module (gnu)
  #:use-module (gnu services base)
  #:use-module (guix gexp)
  #:export (greet-services
            greet-packages))

(define tuigreet (specification->package "tuigreet"))

(define greet-packages
 (append
  (map specification->package
  '(
   "greetd"
   ))
   (list tuigreet)
))

(define greet-services
  (list
   (service greetd-service-type
     (greetd-configuration
       (terminals
        (list
         (greetd-terminal-configuration
           (terminal-vt "7")
           (terminal-switch #t)
           (default-session-command
            #~(string-append
               #$tuigreet
               "/bin/tuigreet"
               " --time"
               " --remember"
               " --sessions /run/current-system/profile/share/wayland-sessions"
              ;" --xsessions /run/current-system/profile/share/xsessions"
)))))))))
