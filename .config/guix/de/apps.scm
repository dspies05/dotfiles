(define-module (de apps)
  #:use-module (gnu)
  #:export (%apps-packages))

(define %apps-packages
  (list (specification->package "libreoffice") 
        (specification->package "bluedevil")
        (specification->package "pavucontrol")
        (specification->package "librewolf")
        (specification->package "mpv")
        ))

