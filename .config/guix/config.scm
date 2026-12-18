(use-modules (gnu)
             (gnu system)
             (gnu system file-systems)
             (gnu packages shells)
             (gnu services)
             (gnu services dbus)
             (gnu services desktop)
             (gnu services pm)
             (gnu services networking)
             (dev c)
             (de apps)
             (de greet)
             (de wm hyprland)
             (nongnu packages linux)
             )

(define base-packages (map specification->package
                        '("fastfetch"
                          "file"
                          "tree"
                          "gnupg"
                          "vis"
                          "vim"
                          "wget"
                          "git"
                          "tmux"
                          "man-db"
                          "openssh"
                          "dbus"
                          "fish")))
;; Before (operating-system ...)
(define root-mapping
  (mapped-device
    (source (uuid "3b022668-74f7-48b6-9d4b-8c6b8c66fedb"))
    (target "cryptroot")
    (type luks-device-mapping)))

(define home-mapping
  (mapped-device
    (source (uuid "c9e09280-c494-4967-80d5-780a5a4810e7"))
    (target "crypthome")
    (type luks-device-mapping)))

(operating-system

  (kernel linux)
  (firmware (cons* iwlwifi-firmware
                   sof-firmware
                 %base-firmware))

  (host-name "guix")
  (timezone "Europe/Berlin")

  (keyboard-layout (keyboard-layout "de"))

  (bootloader (bootloader-configuration
                (bootloader grub-efi-bootloader)
                (targets '("/boot/efi"))))

  ;; LUKS devices
  (mapped-devices (list root-mapping home-mapping))

  ;; Filesystems
  (file-systems (cons* (file-system
                         (device (file-system-label "root"))
                         (mount-point "/")
                         (type "ext4")
                         (dependencies (list root-mapping)))

                       (file-system
                         (device (file-system-label "home"))
                         (mount-point "/home")
                         (type "ext4")
                         (dependencies (list home-mapping)))

                       (file-system
                         (device (file-system-label "EFI"))
                         (mount-point "/boot/efi")
                         (type "vfat"))

                       %base-file-systems))

  (users (cons (user-account
                 (name "moby")
                 (group "users")
                 (shell (file-append fish "/bin/fish"))
                 (supplementary-groups '("wheel" "netdev" "audio" "video")))
               %base-user-accounts))


  (packages (append base-packages
					greet-packages
					%c-dev-packages
					%wm-packages
					%apps-packages 
					%base-packages))

  (services
   (append %base-services greet-services ;%wm-services
           (list (service network-manager-service-type)
                 (service wpa-supplicant-service-type)
                 (service elogind-service-type)
                 (service dbus-root-service-type)
                 (service polkit-service-type)
                 (service bluetooth-service-type)
                 (service power-profiles-daemon-service-type)
))))
