# LinuxAdminTool

![Bash](https://img.shields.io/badge/Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white) ![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat-square&logo=linux&logoColor=black)

Script en **Bash** para administrar un sistema Linux desde un menú en la terminal. Proyecto del módulo de Implantación de Sistemas Operativos de 1º ASIR.

## Qué hace

| Menú | Funciones |
|---|---|
| Comandos básicos | Directorio actual, archivos ocultos, cambiar de directorio, usuario, fecha, calendario, información del sistema, grupo y nombre del equipo |
| Ficheros | Crear, editar con nano, ver, copiar, mover, borrar y listar |
| Directorios | Crear, borrar, mover y ver contenido |
| Permisos | Ver, asignar, añadir y quitar permisos con `chmod` para usuario, grupo, otros o todos |
| Usuarios | Crear con carpeta personal, borrar, cambiar contraseña y listar usuarios |
| Calculadora | Suma, resta, división, multiplicación y resto encadenando resultados |
| Registro | Muestra las últimas acciones guardadas en `registro.log` |

## Características

- Menús con colores: verde para lo correcto, rojo para errores y amarillo para avisos.
- Pide confirmación antes de borrar ficheros, directorios o usuarios.
- Comprueba que los ficheros, rutas y usuarios existen antes de actuar.
- No falla si el usuario escribe letras o deja la opción vacía.
- Guarda un registro con fecha, hora y usuario de cada acción importante.

## Cómo usarlo

```bash
git clone https://github.com/seergiio13/LinuxAdminTool.git
cd LinuxAdminTool
chmod +x proyectolinux.sh
./proyectolinux.sh
```

La gestión de usuarios usa `sudo`, así que el usuario tiene que tener permisos de administrador.

## Vista previa

```
===============================
          MENÚ PRINCIPAL
===============================
1.- Comandos básicos
2.- Gestión de ficheros
3.- Gestión de directorios
4.- Gestión de permisos
5.- Gestión de usuarios
6.- Calculadora
7.- Ver registro de acciones
8.- Salir
===============================
Dame una opción:
```

## Tecnologías

Bash · Linux · chmod · useradd · awk

## Autor

Sergio Infantes Ramos · 1º ASIR DUAL · Digitech FP Madrid
