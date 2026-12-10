
#!/bin/bash
#
# setup-pipewire-void.sh
# Instalación y configuración de PipeWire en Void Linux
# Init: Runit
#

set -e

echo "======================================"
echo "  PipeWire Setup - Void Linux"
echo "======================================"

# Comprobar root
if [ "$EUID" -eq 0 ]; then
    echo "Ejecuta este script como usuario normal, no como root."
    exit 1
fi

# Comprobar Void Linux
if [ ! -f /etc/void-release ]; then
    echo "Este script está diseñado para Void Linux."
    exit 1
fi

# Instalar paquetes
echo "[1/4] Instalando paquetes..."

sudo xbps-install -S pipewire wireplumber alsa-pipewire pulseaudio-utils pavucontrol

# Configurar PipeWire
echo "[2/4] Configurando PipeWire..."

mkdir -p "$HOME/.config/pipewire/pipewire.conf.d"

# Configuración WirePlumber
if [ -f /usr/share/examples/wireplumber/10-wireplumber.conf ]; then
    ln -sf /usr/share/examples/wireplumber/10-wireplumber.conf \
        "$HOME/.config/pipewire/pipewire.conf.d/10-wireplumber.conf"
fi

# Configuración PulseAudio
if [ -f /usr/share/examples/pipewire/20-pipewire-pulse.conf ]; then
    ln -sf /usr/share/examples/pipewire/20-pipewire-pulse.conf \
        "$HOME/.config/pipewire/pipewire.conf.d/20-pipewire-pulse.conf"
fi

# Configurar ALSA
echo "[3/4] Configurando ALSA..."

sudo mkdir -p /etc/alsa/conf.d

if [ -f /usr/share/alsa/alsa.conf.d/50-pipewire.conf ]; then
    sudo ln -sf /usr/share/alsa/alsa.conf.d/50-pipewire.conf \
        /etc/alsa/conf.d/50-pipewire.conf
fi

if [ -f /usr/share/alsa/alsa.conf.d/99-pipewire-default.conf ]; then
    sudo ln -sf /usr/share/alsa/alsa.conf.d/99-pipewire-default.conf \
        /etc/alsa/conf.d/99-pipewire-default.conf
fi

# Finalizar
echo "[4/4] Configuración terminada."

echo ""
echo "======================================"
echo " Instalación completada."
echo "======================================"
echo ""
echo "Para probar PipeWire, ejecuta:"
echo ""
echo "  pipewire"
echo "  wireplumber"
echo "  pipewire-pulse"
echo ""
echo "Y comprueba:"
echo ""
echo "  wpctl status"
echo "  pactl info"
echo ""
echo "Servidor esperado:"
echo "  PulseAudio (on PipeWire)"
echo ""
echo "Nota: configura el inicio automático"
echo "desde tu gestor de sesión."

