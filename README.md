# void-tobss-install
Instalacion de Void Linux personal, con todo lo esencial para mi

# Instalacion base
# Montar en /dev/sda
     /dev/sda1 (/efi/boot) y /dev/sda2 (/)

# Post-instalacion
# Añadir Nonfree y Multilin repos
     sudo xbps-install void-repo-nonfree void-repo-multilib void-repo-multilib-nonfree
# Actualizar xbps y todos los paquetes
     sudo xbps-install -u xbps
     sudo xbps-install -Syu
# Instalar drivers de Intel
    sudo xbps-install mesa-dri vulkan-loader mesa-vulkan-intel intel-video-accel
## Reinicia
    sudo reboot
# Instalar Network Manager y habilitarlo
    sudo xbps-install NetworkManager
## Deshabilitar dhcpcd y wpa_supplicant antes de activar NM
    sudo rm /var/service/dhcpcd
    sudo rm /var/service/wpa_supplicant
## Habilitar NM y dbus
    sudo ln -s /etc/sv/dbus /var/service/
    sudo ln -s /etc/sv/NetworkManager /var/service/
### Conectarse a internet
    sudo nmtui
# Instalar seatd y turnstile
    sudo xbps-install -S turnstile seatd
## Habilitar turnstile y seatd
    sudo ln -s /etc/sv/turnstiled /var/service/
    sudo ln -s /etc/sv/seatd /var/service/
#### Añadir usuario al grupo "_seatd"
    sudo usermod -aG _seatd "usuario"
# Instalar y configurar acpid
    sudo xbps-install acpid
## Habilitar acpid
    sudo ln -s /etc/sv/acpid /var/service/
## Editar /etc/acpi/handler.sh
    sudo nano /etc/acpi/handler.sh
Comentar o borrar la linea "shutdown -P now"
# Instalar Pulseadio
    sudo xbps-install pulseaudio alsa-plugins-pulseaudio pavucontrol alsa-utils
## Editar /etc/pulse/client.conf
    sudo nano /etc/pulse/client.conf
Habilitar auto-spawn
# Instalar Display manager y habilitarlo
## Como preferencia, se usara Ly
    sudo xbps-install ly
## Habilitar Ly
    sudo ln -s /etc/sv/ly /var/service/
# Instalar XDG
    sudo xbps-install xdg-desktop-portal xdg-desktop-portal-wlr
# Instalar DE/WM (Niri en este caso)
    sudo xbps-install niri fuzzel waybar foot xorg-server-xwayland
## (Opcional) Añadir "prefer-no-csd" en config.kdl

## Habilitar dbus-run-session al inicio
    sudo nano /usr/share/wayland-sessions/niri.desktop
Añadir "dbus-run-session" en la seccion Exec
# Reinicar
    sudo reboot
# Toques finales
   ## Instalar swaybg (Fondos de pantalla), Thunar o Yazi
       sudo xbps-install swaybg Thunar yazi
   ### Ejecutar "swaybg -h" para ayuda    

    
