(define-module (de apps)
  #:use-module (gnu)
  #:export (%apps-packages))

(define %apps-packages
  (map specification->package 
        '("libreoffice"
          "bluedevil"
          "pavucontrol"
          "librewolf"
          "mpv"
          "yazi")
        ))

