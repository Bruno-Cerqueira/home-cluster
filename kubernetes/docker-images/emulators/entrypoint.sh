#!/bin/bash
#!set -e

#!Xorg :0 -nolisten tcp &
#!sleep 3

#!sunshine &

#!sleep 2

#!exec "$XAPP" $XAPP_ARGS//
#!/bin/bash
set -e

echo "=== Limpando travas antigas do X11 ==="
rm -f /tmp/.X0-lock
rm -rf /tmp/.X11-unix/X0

echo "=== Iniciando Xorg ==="
Xorg :0 -nolisten tcp &
sleep 3

# Checagem de segurança: O Xorg sobreviveu após 3 segundos?
if ! ps aux | grep -v grep | grep -q Xorg; then
    echo "ERROR: O Xorg morreu logo após iniciar no boot!"
    echo "=== Exibindo o log real do Xorg (/var/log/Xorg.0.log) ==="
    cat /var/log/Xorg.0.log
    exit 1
fi

echo "=== Iniciando Sunshine ==="
exec sunshine
