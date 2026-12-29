#!/bin/bash

if [ -z $1 ]; then
        echo "uso: $0 <usuario>"
        exit 2
fi

shell_valido () {
       if [ "$1" = "/bin/bash" ]; then
             return 0
       else
             return 1
       fi
}

contador=0
status=0
for recp_user in $@; do 
        for usuario in $(cat /etc/passwd_copy); do
                if [ "$recp_user" = "$(echo $usuario | cut -d: -f1)" ]; then
                        if [ "$(echo $usuario | cut -d: -f3)" -ge 1000 ]; then
                                if shell_valido $(echo $usuario | cut -d: -f7); then
                                        if [ -n "$(echo $usuario | cut -d: -f6)" ]; then
                                                ((contador++))
                                                echo "$usuario -> $(echo $usuario | cut -d: -f6)"
                                        fi
                                fi
                        fi
                 fi
        done
        if ! grep -q "^$recp_user" /etc/passwd_copy; then
                 status=1
        fi
done 
echo "Total ativos: $contador"

exit $status