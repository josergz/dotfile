# Dotfiles

Setup automático para configurar y personalizar mi entorno de desarrollo en Windows.

---

## 🛠️ Requisitos Previos

- **Windows 10 / 11**
- **PowerShell 5.1+** o **PowerShell Core (7+)**
- Administrador de paquetes **winget** (incluido por defecto en Windows 10/11)

---

## 🚀 Instalación

1. **Descargar el repositorio**
   - Descarga el archivo **ZIP** desde GitHub y extráelo, o clona el repositorio directamente:
     ```powershell
     git clone [https://github.com/tu-usuario/dotfiles.git](https://github.com/tu-usuario/dotfiles.git)
     cd dotfiles
     ```

2. **Abrir PowerShell**
   - Navega a la carpeta del proyecto y abre una ventana de **PowerShell**.

3. **Habilitar la ejecución de scripts**
   Si aparece un error de permisos como `...no está habilitado en este sistema para ejecutar scripts`, ejecuta el siguiente comando para autorizar scripts locales de forma segura:

   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force

   ```

4. Ejecutar:

   ```powershell
   .\install.ps1
   ```

Este script instala programas con winget y configura mi entorno de terminal y git.
