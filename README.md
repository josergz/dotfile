# Dotfiles & Windows Dev Environment

Setup automático para configurar y personalizar mi entorno de desarrollo en Windows.

---

## 🛠️ Requisitos Previos

- **Windows 10 / 11**
- **PowerShell 7+** (Recomendado) o **Windows PowerShell 5.1**
- **Windows Terminal**
- Conexión a Internet

---

## 🚀 Instalación

1. **Clonar o descargar el repositorio**
   - Abre una terminal y clona el repositorio (o descárgalo en `.zip` y extráelo):

2. **Abrir PowerShell**
   - Navega a la carpeta del proyecto y abre una ventana de **PowerShell** en ese directorio.

3. **Habilitar la ejecución de scripts**
   - Si aparece un error de permisos como:
     `...no está habilitado en este sistema para ejecutar scripts`, ejecuta el siguiente comando para autorizar scripts locales de forma segura:

   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force

   ```

4. **Ejecutar el instalador**

- Corre el script principal:

```powershell
.\install.ps1
```

> **Nota:** El script solicitará elevación de Administrador automáticamente, esto es es necesario para instalar las fuentes en el sistema.

---

## ⚙️ Configuración Post-Instalación (Windows Terminal)

Para que los iconos se rendericen correctamente tras la instalación:

1. Abre **Windows Terminal** y presiona `Ctrl + ,` (Configuración).
2. En el panel lateral izquierdo, ve a **Perfiles** ➔ **PowerShell** (o _Valores predeterminados_).
3. Entra en la sección **Apariencia**.
4. En **Tipo de letra** (_Font face_), selecciona:
   - **`Hack Nerd Font`** (o `Hack NF`).
5. Haz clic en **Guardar**.

---
