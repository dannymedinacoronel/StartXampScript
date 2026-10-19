#!/bin/bash

# 1. Verificar si se ejecuta como root (sudo)
if [ "$EUID" -ne 0 ]; then
  echo "❌ Error: Este script debe ejecutarse con privilegios de administrador (sudo)."
  echo "Uso: sudo ./iniciar_lamp.sh"
  exit 1
fi

echo "=========================================="
echo "    GESTIÓN DE ENTORNO WEB (APACHE/XAMPP)"
echo "=========================================="

# 2. Detener el servicio Apache nativo del sistema
echo "-> Deteniendo Apache del sistema (/etc/init.d/apache2)..."
if systemctl is-active --quiet apache2 || [ -f /etc/init.d/apache2 ]; then
    /etc/init.d/apache2 stop &>/dev/null
    echo "   [OK] Apache del sistema detenido."
else
    echo "   [INFO] Apache del sistema no estaba activo o no se encontró."
fi

# 3. Comprobar que XAMPP existe y arrancarlo
LAMPM_PATH="/opt/lampp/lampp"
if [ -f "$LAMPM_PATH" ]; then
    echo "-> Iniciando XAMPP (/opt/lampp)..."
    $LAMPM_PATH start
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "=========================================="
        echo "   [¡ÉXITO!] XAMPP se ha iniciado con éxito."
        echo "=========================================="
    else
        echo ""
        echo "❌ Error al intentar arrancar XAMPP."
        exit 1
    fi
else
    echo "❌ Error: No se encuentra la ruta de XAMPP en $LAMPM_PATH."
    exit 1
fi
