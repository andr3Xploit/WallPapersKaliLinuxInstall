#! /bin/bash

VERDE="\033[32m"
RESET="\033[0m"
ROJO="\033[31m"

echo -e "${VERDE}"
echo "==================================="
echo "   Herramienta creada por andr3    "
echo "==================================="
echo -e "${RESET}"


if [ "$EUID" -ne 0 ];then
        echo -e "${ROJO} Debes ejecutar el código con permisos root"
        exit
fi

echo "Elige la versión de wallpapers a instalar:"
echo "1) 2019.4"
echo "2) 2020.4"
echo "3) 2022"
echo "4) 2023"
echo "5) 2024"
echo "6) 2025"
echo "7) Todos"
read -p "Opción: " eleccion


function installWallpapers() {
    if [ "$eleccion" -eq 1 ];then
            apt install -y kali-wallpapers-2019.4
    elif [ "$eleccion" -eq 2 ];then
            apt install -y kali-wallpapers-2020.4
    elif [ "$eleccion" -eq 3 ];then
            apt install -y kali-wallpapers-2022
    elif [ "$eleccion" -eq 4 ];then
            apt install -y kali-wallpapers-2023
    elif [ "$eleccion" -eq 5 ];then
            apt install -y kali-wallpapers-2024
    elif [ "$eleccion" -eq 6 ];then
            apt install -y kali-wallpapers-2025
    elif [ "$eleccion" -eq 7 ];then
            apt install -y kali-wallpapers-2019.4
            apt install -y kali-wallpapers-2020.4
            apt install -y kali-wallpapers-2022
            apt install -y kali-wallpapers-2023
            apt install -y kali-wallpapers-2024
            apt install -y kali-wallpapers-2025
    else
        echo "Opción inválida"
    fi
}
installWallpapers
