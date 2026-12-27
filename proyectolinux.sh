#!/bin/bash
# =============================================================
#  LinuxAdminTool - Script de administración básica de Linux
#  Autor: Sergio Infantes Ramos - 1º ASIR
# =============================================================

# ---------- Colores ----------
VERDE="\e[32m"
ROJO="\e[31m"
AMARILLO="\e[33m"
AZUL="\e[36m"
NC="\e[0m"

# ---------- Fichero de log, junto al script ----------
LOG="$(dirname "$(readlink -f "$0")")/registro.log"

# ---------- Funciones de ayuda ----------
titulo()
{
clear
echo -e "${AZUL}============================="
echo -e "   $1"
echo -e "=============================${NC}"
echo
}

ok()
{
echo -e "${VERDE}[OK] $1${NC}"
}

error()
{
echo -e "${ROJO}[ERROR] $1${NC}"
}

aviso()
{
echo -e "${AMARILLO}[!] $1${NC}"
}

pausa()
{
read -p "Pulsa enter para continuar" tecla
}

registrar()
{
echo "$(date '+%Y-%m-%d %H:%M:%S') | $(whoami) | $1" >> "$LOG"
}

confirmar()
{
read -p "$1 (s/n): " respuesta
[ "$respuesta" = "s" ] || [ "$respuesta" = "S" ]
}

es_numero()
{
[[ "$1" =~ ^-?[0-9]+$ ]]
}

# =============================================================
#  MENÚ PRINCIPAL
# =============================================================
menuprincipal()
{
clear
echo -e "${AZUL}===============================${NC}"
echo -e "          MENÚ PRINCIPAL"
echo -e "${AZUL}===============================${NC}"
echo "1.- Comandos básicos"
echo "2.- Gestión de ficheros"
echo "3.- Gestión de directorios"
echo "4.- Gestión de permisos"
echo "5.- Gestión de usuarios"
echo "6.- Calculadora"
echo "7.- Ver registro de acciones"
echo "8.- Salir"
echo -e "${AZUL}===============================${NC}"
read -p "Dame una opción: " opcion
}

# =============================================================
#  1. COMANDOS BÁSICOS
# =============================================================
menudecomandos()
{
clear
echo -e "${AZUL}===========================================${NC}"
echo "      COMANDOS BÁSICOS"
echo -e "${AZUL}===========================================${NC}"
echo "1.- Mostrar el directorio de trabajo actual"
echo "2.- Listar los archivos y directorios ocultos"
echo "3.- Cambiar de directorio"
echo "4.- Limpiar la pantalla del terminal"
echo "5.- Nombre de usuario actual"
echo "6.- Fecha y hora del sistema"
echo "7.- Calendario"
echo "8.- Información del sistema"
echo "9.- Grupo principal de usuario"
echo "10.- Nombre del equipo"
echo "11.- Volver al menú"
echo -e "${AZUL}===========================================${NC}"
read -p "Dame una opción: " opcion1
}

operaciones()
{
menudecomandos
while [ "$opcion1" != "11" ]
do
case "$opcion1" in
1)
titulo "MOSTRAR DIRECTORIO"
echo "El directorio actual es:"
pwd
pausa ;;
2)
titulo "LISTAR ARCHIVOS"
echo "La lista de archivos es:"
ls -a
pausa ;;
3)
titulo "CAMBIAR DE DIRECTORIO"
read -p "Dime ruta para cambiar de directorio: " directorio
if [ -d "$directorio" ]; then
cd "$directorio"
ok "Ahora estás en: $(pwd)"
registrar "Cambio de directorio a $(pwd)"
else
error "El directorio no existe."
fi
pausa ;;
4)
titulo "LIMPIAR PANTALLA"
echo "Limpiando..."
sleep 1
clear ;;
5)
titulo "MOSTRAR USUARIO"
echo "El nombre del usuario es:"
whoami
pausa ;;
6)
titulo "FECHA Y HORA ACTUAL"
echo "La fecha y hora del sistema es:"
date
pausa ;;
7)
titulo "MOSTRAR CALENDARIO"
read -p "Introduce el mes (1-12): " mes
read -p "Introduce el año: " anio
if es_numero "$mes" && es_numero "$anio" && [ "$mes" -ge 1 ] && [ "$mes" -le 12 ]; then
cal "$mes" "$anio"
else
error "Mes o año no válidos."
fi
pausa ;;
8)
titulo "INFORMACIÓN DEL SISTEMA"
uname -a
pausa ;;
9)
titulo "GRUPO PRINCIPAL"
echo "Tu grupo principal es:"
id -gn
pausa ;;
10)
titulo "NOMBRE DEL EQUIPO"
hostname
pausa ;;
*)
error "Opción incorrecta."
sleep 1 ;;
esac
menudecomandos
done
}

# =============================================================
#  2. GESTIÓN DE FICHEROS
# =============================================================
menuficheros()
{
clear
echo -e "${AZUL}==================================${NC}"
echo "       GESTIÓN DE FICHEROS"
echo -e "${AZUL}==================================${NC}"
echo "1.- Crear fichero"
echo "2.- Modificar contenido de un fichero"
echo "3.- Ver contenido de un fichero"
echo "4.- Copiar fichero"
echo "5.- Mover fichero"
echo "6.- Borrar fichero"
echo "7.- Ver ficheros"
echo "8.- Volver"
echo -e "${AZUL}==================================${NC}"
read -p "Elige una opción: " opcion2
}

operacionesficheros()
{
menuficheros
while [ "$opcion2" != "8" ]
do
case "$opcion2" in
1)
titulo "CREAR FICHERO"
read -p "Introduce la ruta completa y el nombre del fichero: " ruta
if [ -e "$ruta" ]; then
aviso "El fichero ya existe."
elif touch "$ruta" 2>/dev/null; then
ok "Fichero creado: $ruta"
registrar "Fichero creado: $ruta"
echo "¿Quieres escribir dentro del fichero?"
echo "1.- Sí"
echo "2.- No"
read -p "Elige una opción: " escribir
case "$escribir" in
1) nano "$ruta"
ok "Texto guardado en el fichero." ;;
2) ok "Fichero creado sin contenido." ;;
*) aviso "Opción incorrecta. No se escribió nada." ;;
esac
else
error "No se pudo crear. Revisa la ruta y los permisos."
fi
pausa ;;
2)
titulo "MODIFICAR CONTENIDO"
read -p "Introduce la ruta completa y el nombre del fichero: " ruta
if [ -f "$ruta" ]; then
nano "$ruta"
registrar "Fichero modificado: $ruta"
else
error "El fichero no existe."
fi
pausa ;;
3)
titulo "VER CONTENIDO"
read -p "Introduzca la ruta y el nombre del fichero a mostrar: " ruta
if [ -f "$ruta" ]; then
cat "$ruta"
else
error "El fichero no existe."
fi
pausa ;;
4)
titulo "COPIAR FICHERO"
ls -p | grep -v /
echo
read -p "Fichero a copiar: " fichero
read -p "Ruta de destino: " destino
read -p "Nuevo nombre del fichero: " nuevo
if [ ! -f "$fichero" ]; then
error "El fichero no existe."
elif [ ! -d "$destino" ]; then
error "La ruta de destino no existe."
elif cp "$fichero" "$destino/$nuevo"; then
ok "Fichero copiado como: $destino/$nuevo"
registrar "Fichero copiado: $fichero -> $destino/$nuevo"
fi
pausa ;;
5)
titulo "MOVER FICHERO"
ls -p | grep -v /
echo
read -p "Fichero a mover: " fichero
read -p "Destino: " destino
if [ ! -f "$fichero" ]; then
error "El fichero no existe."
elif mv "$fichero" "$destino"; then
ok "Fichero movido."
registrar "Fichero movido: $fichero -> $destino"
fi
pausa ;;
6)
titulo "BORRAR FICHERO"
read -p "Introduzca la ruta y el fichero que deseas borrar: " fichero
if [ ! -f "$fichero" ]; then
error "El fichero no existe."
elif confirmar "¿Seguro que quieres borrar $fichero?"; then
rm "$fichero"
ok "Fichero borrado."
registrar "Fichero borrado: $fichero"
else
aviso "Cancelado. No se ha borrado nada."
fi
pausa ;;
7)
titulo "VER FICHEROS"
read -p "Introduzca la ruta de donde deseas ver los ficheros: " ruta
if [ -d "$ruta" ]; then
ls "$ruta"
else
error "La ruta no existe."
fi
pausa ;;
*)
error "Opción incorrecta."
sleep 1 ;;
esac
menuficheros
done
}

# =============================================================
#  3. GESTIÓN DE DIRECTORIOS
# =============================================================
menudirectorios()
{
clear
echo -e "${AZUL}===============================${NC}"
echo "      GESTIÓN DE DIRECTORIOS"
echo -e "${AZUL}===============================${NC}"
echo "1.- Crear directorio"
echo "2.- Borrar directorio"
echo "3.- Mover directorio"
echo "4.- Ver contenido"
echo "5.- Volver"
echo -e "${AZUL}===============================${NC}"
read -p "Elige una opción: " opcion3
}

operacionesdirectorios()
{
menudirectorios
while [ "$opcion3" != "5" ]
do
case "$opcion3" in
1)
titulo "CREAR DIRECTORIO"
read -p "Introduce la ruta donde quieres crearlo: " ruta
read -p "Introduce el nombre del directorio: " directorio
if [ ! -d "$ruta" ]; then
error "La ruta no existe."
elif [ -e "$ruta/$directorio" ]; then
aviso "Ya existe algo con ese nombre."
elif mkdir "$ruta/$directorio"; then
ok "Directorio creado en: $ruta/$directorio"
registrar "Directorio creado: $ruta/$directorio"
fi
pausa ;;
2)
titulo "ELIMINAR DIRECTORIO"
echo "Directorios disponibles del directorio actual:"
ls -d */ 2>/dev/null
echo
read -p "Introduce la ruta donde quieres borrarlo: " ruta
read -p "Introduzca el nombre del directorio que quiera borrar: " nombre
if [ ! -d "$ruta/$nombre" ]; then
error "El directorio no existe."
elif confirmar "¿Seguro que quieres borrar $ruta/$nombre y TODO su contenido?"; then
rm -r "$ruta/$nombre"
ok "Directorio borrado."
registrar "Directorio borrado: $ruta/$nombre"
else
aviso "Cancelado. No se ha borrado nada."
fi
pausa ;;
3)
titulo "MOVER DIRECTORIO"
echo "Directorios disponibles en el directorio actual:"
ls -d */ 2>/dev/null
echo
read -p "Directorio que quieras mover: " directorio
read -p "Destino: " destino
if [ ! -d "$directorio" ]; then
error "El directorio no existe."
elif mv "$directorio" "$destino"; then
ok "Directorio movido."
registrar "Directorio movido: $directorio -> $destino"
fi
pausa ;;
4)
titulo "VER DIRECTORIOS"
read -p "Introduzca la ruta para ver los directorios: " ruta
if [ -d "$ruta" ]; then
ls -d "$ruta"/*/ 2>/dev/null || aviso "No hay directorios dentro."
else
error "La ruta no existe."
fi
pausa ;;
*)
error "Opción incorrecta."
sleep 1 ;;
esac
menudirectorios
done
}

# =============================================================
#  4. GESTIÓN DE PERMISOS
# =============================================================
menudepermisos()
{
clear
echo -e "${AZUL}===============================${NC}"
echo "       GESTIÓN DE PERMISOS"
echo -e "${AZUL}===============================${NC}"
echo "1.- Ver permisos"
echo "2.- Asignar permisos"
echo "3.- Añadir permisos"
echo "4.- Quitar permisos"
echo "5.- Volver"
echo -e "${AZUL}===============================${NC}"
read -p "Elige una opción: " opcion6
}

# Pide a quién y qué permisos. Deja el resultado en $quien y $permisos.
# Devuelve error si algo no es válido.
pedirpermisos()
{
clear
echo "¿A quién?"
echo "u = Usuario"
echo "g = Grupo"
echo "o = Otros"
echo "a = Todos"
read -p "Elige u/g/o/a: " quien
case "$quien" in
u|g|o|a) ;;
*) error "Opción incorrecta."; return 1 ;;
esac

clear
echo "¿Qué permisos?"
echo "1.- Lectura"
echo "2.- Escritura"
echo "3.- Ejecución"
echo "4.- Lectura y escritura"
echo "5.- Lectura y ejecución"
echo "6.- Escritura y ejecución"
echo "7.- Lectura, escritura y ejecución"
read -p "Elige una opción: " tipo
case "$tipo" in
1) permisos=r ;;
2) permisos=w ;;
3) permisos=x ;;
4) permisos=rw ;;
5) permisos=rx ;;
6) permisos=wx ;;
7) permisos=rwx ;;
*) error "Opción incorrecta."; return 1 ;;
esac
}

# $1 = operador de chmod: = asigna, + añade, - quita
cambiarpermisos()
{
echo "Permisos del directorio actual:"
ls -l
echo
read -p "Introduzca el nombre o la ruta del directorio/fichero: " nombre
if [ ! -e "$nombre" ]; then
error "El directorio o fichero no existe."
elif pedirpermisos; then
if chmod "$quien$1$permisos" "$nombre"; then
ok "Permisos cambiados. Así queda:"
ls -ld "$nombre"
registrar "chmod $quien$1$permisos $nombre"
fi
fi
pausa
}

operacionespermisos()
{
menudepermisos
while [ "$opcion6" != "5" ]
do
case "$opcion6" in
1)
titulo "VER PERMISOS"
echo "Contenido del directorio actual:"
ls
echo
read -p "Introduzca el nombre del fichero o directorio: " nombre
if [ -e "$nombre" ]; then
ls -ld "$nombre"
else
error "El directorio o fichero no existe."
fi
pausa ;;
2)
titulo "ASIGNAR PERMISOS"
cambiarpermisos "=" ;;
3)
titulo "AÑADIR PERMISOS"
cambiarpermisos "+" ;;
4)
titulo "QUITAR PERMISOS"
cambiarpermisos "-" ;;
*)
error "Opción incorrecta."
sleep 1 ;;
esac
menudepermisos
done
}

# =============================================================
#  5. GESTIÓN DE USUARIOS
# =============================================================
listarusuarios()
{
echo "Usuarios del sistema:"
awk -F: '$3 >= 1000 && $3 < 65534 {print " - " $1}' /etc/passwd
echo
}

menudeusuarios()
{
clear
echo -e "${AZUL}===============================${NC}"
echo "        GESTIÓN DE USUARIOS"
echo -e "${AZUL}===============================${NC}"
echo "1.- Crear usuario"
echo "2.- Borrar usuario"
echo "3.- Cambiar contraseña"
echo "4.- Ver usuarios"
echo "5.- Volver"
echo -e "${AZUL}===============================${NC}"
read -p "Elige una opción: " opcion4
}

operacionusuarios()
{
menudeusuarios
while [ "$opcion4" != "5" ]
do
case "$opcion4" in
1)
titulo "CREAR USUARIO"
read -p "Nombre del usuario a crear: " usuario
if [ -z "$usuario" ]; then
error "El nombre no puede estar vacío."
elif id "$usuario" &>/dev/null; then
error "El usuario $usuario ya existe."
elif sudo useradd -m -s /bin/bash "$usuario"; then
sudo passwd "$usuario"
ok "Usuario $usuario creado con carpeta /home/$usuario"
registrar "Usuario creado: $usuario"
fi
pausa ;;
2)
titulo "BORRAR USUARIO"
listarusuarios
read -p "Nombre del usuario a borrar: " usuario
if ! id "$usuario" &>/dev/null; then
error "El usuario no existe."
elif [ "$usuario" = "$(whoami)" ]; then
error "No puedes borrar tu propio usuario."
elif confirmar "¿Seguro que quieres borrar a $usuario y su carpeta personal?"; then
if sudo userdel -r "$usuario" 2>/dev/null; then
ok "Usuario borrado."
registrar "Usuario borrado: $usuario"
else
error "No se pudo borrar el usuario."
fi
else
aviso "Cancelado. No se ha borrado nada."
fi
pausa ;;
3)
titulo "CAMBIAR CONTRASEÑA"
listarusuarios
read -p "Nombre del usuario para cambiar contraseña: " usuario
if id "$usuario" &>/dev/null; then
sudo passwd "$usuario" && registrar "Contraseña cambiada: $usuario"
else
error "El usuario no existe."
fi
pausa ;;
4)
titulo "VER USUARIOS"
listarusuarios
pausa ;;
*)
error "Opción incorrecta."
sleep 1 ;;
esac
menudeusuarios
done
}

# =============================================================
#  6. CALCULADORA
# =============================================================
menucalculadora()
{
clear
echo -e "${AZUL}===============================${NC}"
echo "          CALCULADORA"
echo -e "${AZUL}===============================${NC}"
if [ "$primera" = "0" ]; then
echo -e "Resultado actual: ${VERDE}$resultado${NC}"
echo -e "${AZUL}-------------------------------${NC}"
fi
echo "1.- Sumar"
echo "2.- Restar"
echo "3.- Dividir"
echo "4.- Multiplicar"
echo "5.- Resto"
echo "6.- Empezar de cero"
echo "7.- Salir"
echo -e "${AZUL}===============================${NC}"
read -p "Dame una opción: " opcion5
}

pedirnumero()
{
read -p "$1" numero
while ! es_numero "$numero"
do
error "Eso no es un número entero."
read -p "$1" numero
done
}

operacionescalculadora()
{
resultado=0
primera=1
menucalculadora
while [ "$opcion5" != "7" ]
do
case "$opcion5" in
1|2|3|4|5)
if [ "$primera" = "1" ]; then
pedirnumero "Introduce el primer número: "
resultado=$numero
primera=0
fi
pedirnumero "Introduzca el segundo número: "
num2=$numero
calculo_ok=1
case "$opcion5" in
1) resultado=$((resultado + num2)) ;;
2) resultado=$((resultado - num2)) ;;
3) if [ "$num2" -eq 0 ]; then error "No se puede dividir entre 0"; calculo_ok=0
   else resultado=$((resultado / num2)); fi ;;
4) resultado=$((resultado * num2)) ;;
5) if [ "$num2" -eq 0 ]; then error "No se puede hacer el resto entre 0"; calculo_ok=0
   else resultado=$((resultado % num2)); fi ;;
esac
[ "$calculo_ok" = "1" ] && ok "El resultado es: $resultado"
pausa ;;
6)
resultado=0
primera=1
ok "Calculadora a cero."
sleep 1 ;;
*)
error "Opción incorrecta."
sleep 1 ;;
esac
menucalculadora
done
}

# =============================================================
#  7. REGISTRO
# =============================================================
verregistro()
{
titulo "REGISTRO DE ACCIONES"
if [ -s "$LOG" ]; then
tail -n 20 "$LOG"
echo
aviso "Se muestran las últimas 20 acciones. Archivo: $LOG"
else
aviso "Todavía no hay acciones registradas."
fi
pausa
}

# =============================================================
#  PROGRAMA PRINCIPAL
# =============================================================
operacionesprincipales()
{
menuprincipal
while [ "$opcion" != "8" ]
do
case "$opcion" in
1) operaciones ;;
2) operacionesficheros ;;
3) operacionesdirectorios ;;
4) operacionespermisos ;;
5) operacionusuarios ;;
6) operacionescalculadora ;;
7) verregistro ;;
*) error "Opción incorrecta."; sleep 1 ;;
esac
menuprincipal
done
clear
ok "Saliendo. ¡Hasta luego!"
}

registrar "Inicio del programa"
operacionesprincipales
registrar "Fin del programa"
