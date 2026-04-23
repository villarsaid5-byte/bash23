LOG="log.txt"

login() {
    echo "Usuario:"
    read user
    echo "Password:"
    read pass

    if [[ "$user" == "admin" && "$pass" == "1234" ]]; then
        echo "Acceso correcto"
        echo "Login correcto $(date)" >> $LOG
    else
        echo "Error de login"
        exit
    fi
}

menu() {
    while true
    do
        echo "1. Crear archivo"
        echo "2. Ver archivos"
        echo "3. Salir"
        read op

        case $op in
            1)
                echo "Nombre archivo:"
                read file
                touch "$file"
                echo "Creado $(date)" >> $LOG
                ;;
            2)
                ls
                ;;
            3)
                echo "Saliendo..."
                break
                ;;
            *)
                echo "Opción inválida"
                ;;
        esac
    done
}

login
menu