#!/bin/bash

set -euo pipefail
umask 077

FECHA=$(date +%Y-%m-%d_%H-%M-%S)
REPORTE="/var/log/esclusa/Auditoria_$FECHA.txt"

{
    echo "OPERACION ESCLUSA"
    echo "REPORTE DE AUDITORIA LINUX"
    echo "Fecha: $(date)"
    echo "Servidor: $(hostname)"

    echo
    echo "===== GRUPOS PRIVILEGIADOS ====="
    getent group sudo esclusa_admin esclusa_operadores

    echo
    echo "===== VALIDACION DE SUDOERS ====="
    visudo -c

    echo
    echo "===== PRIVILEGIOS DEL ADMINISTRADOR ====="
    sudo -l -U usradmin-lnx

    echo
    echo "===== PRIVILEGIOS DEL OPERADOR ====="
    sudo -l -U operador-lnx

    echo
    echo "===== CUENTAS SIN INICIO REGISTRADO EN 90 DIAS ====="
    lastlog -b 90 -u 1000-59999

    echo
    echo "===== REGISTROS DE SUDO ====="
    tail -n 20 /var/log/sudo-esclusa.log

    echo
    echo "===== CONFIGURACION SSH ====="

    if [ ! -d /run/sshd ]; then
        install -d -o root -g root -m 0755 /run/sshd
    fi

    sshd -T | grep -E '^(permitrootlogin|pubkeyauthentication|passwordauthentication|kbdinteractiveauthentication|authenticationmethods) '

    echo
    echo "===== FIN DEL REPORTE ====="

} 2>&1 | tee "$REPORTE"

echo "Reporte guardado en: $REPORTE"
