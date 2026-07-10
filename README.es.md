# Kit de Automatización de Active Directory con PowerShell

**Colección de scripts profesionales para automatizar tareas administrativas en Active Directory.**

## Descripción General

Colección de scripts desarrollados en PowerShell orientados a la automatización de tareas administrativas frecuentes en entornos Active Directory.

El proyecto incluye generación de reportes de usuarios deshabilitados, auditoría de cuentas inactivas y organización automática de usuarios dentro de Unidades Organizativas (OU).

Estos scripts permiten optimizar tareas repetitivas de administración de identidades, mejorar procesos de limpieza de cuentas y facilitar la gestión del ciclo de vida de usuarios dentro de un dominio Windows Server.

## Tecnologías Utilizadas

- **PowerShell** 5.0+
- **Módulo Active Directory PowerShell**
- **Windows Server** 2016+
- **Active Directory Domain Services (AD DS)**
- **Exportación de datos mediante CSV**
- **Active Directory Users and Computers (ADUC)**

## Características

✅ Exportar usuarios deshabilitados a reportes CSV  
✅ Identificar cuentas inactivas por año de login  
✅ Mover automáticamente usuarios a Unidades Organizativas específicas  
✅ Generar documentación lista para auditoría  
✅ Manejo seguro de credenciales  

## Inicio Rápido

### Requisitos Previos

- Windows Server con Active Directory instalado
- PowerShell 5.0 o superior
- Permisos de Administrador en el dominio
- Módulo de PowerShell para Active Directory cargado

### Instalación

1. Clona este repositorio:
```powershell
git clone https://github.com/joaquinHUB/active-directory-powershell-toolkit.git
cd active-directory-powershell-toolkit
```

2. Revisa los scripts antes de ejecutarlos (mejor práctica)

3. Ejecuta con permisos apropiados

---

## Documentación de Scripts

### Script 1 - Exportación de Usuarios Deshabilitados de Active Directory

**Objetivo**

Generar un reporte en formato CSV con todos los usuarios deshabilitados de Active Directory, incluyendo información relevante de cada cuenta.

Este reporte puede utilizarse para tareas de auditoría, revisión de cuentas inactivas y procesos de mantenimiento del dominio.

**Uso**
```powershell
.\Export-DisabledUsers.ps1
```

**Salida**  
Crea `UsuariosDeshabilitados.csv` en tu Escritorio

**Explicación Técnica**

**Import-Module ActiveDirectory**

Carga el módulo de Active Directory para PowerShell, habilitando los comandos necesarios para consultar y administrar objetos dentro del dominio.

Permite utilizar cmdlets como:
- `Get-ADUser`
- `Move-ADObject`
- `Set-ADUser`

**Get-ADUser**

Consulta usuarios existentes dentro de Active Directory aplicando un filtro específico.

En este caso permite obtener únicamente usuarios cuyo estado sea deshabilitado.

**Enabled -eq $false**

Filtra las cuentas donde el atributo Enabled tenga valor falso.

Esto significa que solamente se mostrarán usuarios que actualmente se encuentran desactivados.

**Properties (Propiedades)**

Permite obtener propiedades adicionales del usuario.

Las propiedades utilizadas son:

- **SamAccountName** - Nombre de inicio de sesión del usuario dentro del dominio
  - Ejemplo: `jperez`

- **Name** - Nombre completo asociado a la cuenta del usuario
  - Ejemplo: `Juan Perez`

- **LastLogonDate** - Fecha del último inicio de sesión registrado del usuario
  - Permite identificar cuentas sin actividad reciente

**Export-Csv**

Exporta la información obtenida hacia un archivo CSV.

El archivo generado puede utilizarse posteriormente para:
- Auditorías
- Reportes administrativos
- Análisis de cuentas inactivas

**Casos de Uso**
- Limpieza de cuentas
- Auditorías de seguridad
- Gestión del ciclo de vida de usuarios

---

### Script 2 - Búsqueda de Usuarios Deshabilitados Según Año del Último Inicio de Sesión

**Objetivo**

Identificar usuarios deshabilitados cuyo último inicio de sesión corresponde a un año determinado.

Este proceso permite detectar cuentas antiguas que pueden requerir revisión o eliminación según políticas internas de seguridad.

**Uso**
```powershell
.\Find-InactiveUsers.ps1
```

**Salida**  
Muestra usuarios deshabilitados desde un año específico (configurable)

**Explicación Técnica**

**Get-ADUser**

Obtiene usuarios deshabilitados almacenados dentro de Active Directory.

**Properties LastLogonDate**

Solicita la propiedad que contiene la fecha del último inicio de sesión registrado.

**Where-Object**

Permite aplicar filtros sobre los objetos obtenidos.

En este caso: `$_.LastLogonDate.Year -eq 2012`

Selecciona únicamente usuarios cuyo último inicio de sesión ocurrió durante el año 2012.

**Select**

Define las propiedades que serán mostradas:
- SamAccountName
- Nombre completo
- Fecha del último inicio de sesión

**Casos de Uso**
- Limpieza de cuentas antiguas
- Auditorías de seguridad
- Revisión del ciclo de vida de usuarios
- Identificación de cuentas abandonadas

---

### Script 3 - Movimiento Automático de Usuarios Deshabilitados

**Objetivo**

Automatizar la organización de usuarios deshabilitados dentro de Active Directory mediante el movimiento automático hacia Unidades Organizativas específicas.

Permite mantener una estructura ordenada del directorio y facilitar futuras tareas administrativas.

**Uso**
```powershell
.\Move-DisabledUsers.ps1
```

**Salida**  
Mueve usuarios deshabilitados a la Unidad Organizativa designada (ej: "OU=Logon_2012")

**Explicación Técnica**

**Get-ADUser -Filter 'Enabled -eq $false'**

Obtiene todos los usuarios deshabilitados del dominio.

**Where-Object { $_.LastLogonDate.Year -eq 2012 }**

Filtro para obtener solamente usuarios cuyo último login fue en 2012.

**ForEach-Object { }**

Itera sobre cada usuario encontrado.

**Move-ADObject -Identity $_.DistinguishedName -TargetPath "OU=Logon_2012"**

- `-Identity` - Identifica el objeto a mover (nombre distinguido del usuario)
- `-TargetPath` - Especifica la Unidad Organizativa destino

**Casos de Uso**
- Organización de la estructura del directorio
- Facilitación de tareas administrativas futuras
- Mejora de la limpieza del dominio
- Cumplimiento de políticas organizacionales

---

## Configuración

Antes de ejecutar los scripts, edita las siguientes variables en cada script:

```powershell
# Ruta de exportación CSV
$rutaCSV = "C:\Users\TuUsuario\Desktop\UsuariosDeshabilitados.csv"

# Ruta de la OU destino (modificar según sea necesario)
$targetOU = "OU=Logon_2012,DC=tudominio,DC=local"

# Filtro de año de login (cambiar al año deseado)
Where-Object { $_.LastLogonDate.Year -eq 2012 }
```

## Consideraciones de Seguridad

⚠️ **Notas Importantes de Seguridad:**

- Nunca hardcodees credenciales en los scripts
- Utiliza siempre cuentas de servicio con permisos mínimos requeridos
- Prueba los scripts en un ambiente no productivo primero
- Habilita la política de ejecución de PowerShell apropiadamente
- Mantén registros de auditoría de ejecuciones de scripts
- Reemplaza nombres de dominio de ejemplo (contoso.local) con tu dominio actual

```powershell
# Establecer política de ejecución (ejecutar como Administrador)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## Mejores Prácticas

✅ Siempre realiza un backup de Active Directory antes de operaciones masivas  
✅ Prueba los scripts con un pequeño subconjunto de usuarios primero  
✅ Revisa los reportes CSV antes de mover usuarios  
✅ Programa los scripts durante ventanas de mantenimiento  
✅ Registra todas las acciones administrativas  
✅ Documenta cualquier personalización realizada en los scripts  

## Solución de Problemas

### "Módulo Active Directory no encontrado"
```powershell
# Instalar RSAT (Remote Server Administration Tools)
Install-WindowsFeature RSAT-AD-PowerShell
```

### Errores de "Acceso Denegado"
- Asegúrate de tener permisos de Domain Admin o AD delegados
- Ejecuta PowerShell como Administrador

### "Ruta de OU no encontrada"
- Verifica que la OU destino existe en tu Active Directory
- Utiliza formato de Nombre Distinguido: `OU=GroupName,DC=domain,DC=local`

## Licencia

MIT License - Ver archivo LICENSE para detalles

## Autor

**Joaquín Roldán**  
IT Support Engineer | SysAdmin  
📧 joaquinrr1995@gmail.com  
🔗 [LinkedIn](https://linkedin.com/in/joaquin-roldan-it)

## Soporte

Para problemas, preguntas o sugerencias, abre un issue en GitHub.

---

*Última actualización: Julio 2026*