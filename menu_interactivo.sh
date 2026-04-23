while true
do
    echo "1. Saludar"
    echo "2. Salir"
    read op

    case $op in
        1) echo "Hola!" ;;
        2) break ;;
        *) echo "Opción inválida" ;;
    esac
done