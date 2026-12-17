(define-module (dev c)
  #:use-module (gnu)
  #:export (%c-dev-packages))

(define %c-dev-packages
  (list (specification->package "bison")
        (specification->package "flex")
        (specification->package "bear")
        (specification->package "gcc-toolchain")
        (specification->package "make")
        (specification->package "pkg-config")
        (specification->package "clang")
))

