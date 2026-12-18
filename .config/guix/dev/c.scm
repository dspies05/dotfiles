(define-module (dev c)
  #:use-module (gnu)
  #:export (%c-dev-packages))

(define %c-dev-packages
  (map specification->package 
      '("bison"
        "flex"
        "bear"
        "gcc-toolchain"
        "make"
        "pkg-config"
        "clang")
))

