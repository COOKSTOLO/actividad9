# Script de PowerShell para configurar y subir el proyecto Ansible Lab a GitHub
# Actividad 9: IaC y Seguridad

Write-Host "🚀 CONFIGURACIÓN AUTOMATIZADA DE ANSIBLE LAB" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Variables de configuración (PERSONALIZAR ESTOS VALORES)
$GITHUB_USERNAME = "Cookstolo"  # ⚠️ CAMBIAR por tu usuario de GitHub
$REPO_NAME = "ansible-lab"
$PROJECT_PATH = Get-Location

Write-Host "📁 Directorio actual: $PROJECT_PATH" -ForegroundColor Yellow
Write-Host "👤 Usuario GitHub: $GITHUB_USERNAME" -ForegroundColor Yellow
Write-Host "📦 Repositorio: $REPO_NAME" -ForegroundColor Yellow
Write-Host ""

# Verificar si Git está instalado
try {
    git --version | Out-Null
    Write-Host "✅ Git está instalado" -ForegroundColor Green
}
catch {
    Write-Host "❌ Git no está instalado. Instala Git primero." -ForegroundColor Red
    Write-Host "Descarga desde: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "🔧 CONFIGURANDO REPOSITORIO GIT..." -ForegroundColor Cyan

# Inicializar repositorio Git si no existe
if (!(Test-Path ".git")) {
    Write-Host "📦 Inicializando repositorio Git..." -ForegroundColor Yellow
    git init
    Write-Host "✅ Repositorio inicializado" -ForegroundColor Green
}
else {
    Write-Host "📦 Repositorio Git ya existe" -ForegroundColor Green
}

# Configurar usuario Git (opcional)
Write-Host ""
$git_user = git config --global user.name
if ([string]::IsNullOrEmpty($git_user)) {
    Write-Host "⚙️ Configurando usuario Git..." -ForegroundColor Yellow
    $nombre = Read-Host "Ingresa tu nombre completo"
    $email = Read-Host "Ingresa tu email"
    git config --global user.name "$nombre"
    git config --global user.email "$email"
    Write-Host "✅ Usuario Git configurado" -ForegroundColor Green
}
else {
    Write-Host "✅ Usuario Git ya configurado: $git_user" -ForegroundColor Green
}

Write-Host ""
Write-Host "📂 AGREGANDO ARCHIVOS AL REPOSITORIO..." -ForegroundColor Cyan

# Crear .gitignore si no existe
if (!(Test-Path ".gitignore")) {
    Write-Host "📄 Creando .gitignore..." -ForegroundColor Yellow
    @"
# Ansible
*.retry
.ansible/
ansible.log

# IDE
.vscode/
.idea/

# OS
.DS_Store
Thumbs.db

# Logs
*.log

# Temporary files
*.tmp
*.temp

# SSH Keys (por seguridad)
*.pem
*.key
id_rsa*

# Variables sensibles
vault_pass.txt
secrets.yml
"@ | Out-File -FilePath ".gitignore" -Encoding UTF8
    Write-Host "✅ .gitignore creado" -ForegroundColor Green
}

# Agregar todos los archivos
Write-Host "📁 Agregando archivos..." -ForegroundColor Yellow
git add .

# Verificar estado
Write-Host ""
Write-Host "📊 Estado del repositorio:" -ForegroundColor Cyan
git status --short

# Hacer commit
Write-Host ""
Write-Host "💾 Realizando commit..." -ForegroundColor Yellow
$commit_message = "Initial commit: Ansible lab for Activity 9 - IaC and Security

- Added Apache webserver playbook (scripts/webserver.yml)
- Added Nginx alternative playbook (scripts/nginx-server.yml)  
- Added Ansible configuration files (ansible.cfg, inventory/hosts)
- Added global variables (group_vars/all.yml)
- Added comprehensive documentation (README.md)
- Ready for AWS Systems Manager deployment"

git commit -m "$commit_message"
Write-Host "✅ Commit realizado" -ForegroundColor Green

# Configurar repositorio remoto
Write-Host ""
Write-Host "🔗 CONFIGURANDO REPOSITORIO REMOTO..." -ForegroundColor Cyan
$remote_url = "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

# Verificar si ya existe el remote
$existing_remote = git remote get-url origin 2>$null
if ($existing_remote) {
    Write-Host "🔗 Remote ya configurado: $existing_remote" -ForegroundColor Green
    $response = Read-Host "¿Deseas actualizar la URL del remote? (s/n)"
    if ($response -eq 's' -or $response -eq 'S') {
        git remote set-url origin $remote_url
        Write-Host "✅ Remote actualizado" -ForegroundColor Green
    }
}
else {
    Write-Host "🔗 Configurando remote: $remote_url" -ForegroundColor Yellow
    git remote add origin $remote_url
    Write-Host "✅ Remote configurado" -ForegroundColor Green
}

# Configurar branch principal
Write-Host ""
Write-Host "🌿 CONFIGURANDO BRANCH PRINCIPAL..." -ForegroundColor Cyan
git branch -M main
Write-Host "✅ Branch principal configurado como 'main'" -ForegroundColor Green

Write-Host ""
Write-Host "📤 LISTOS PARA PUSH!" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🔑 ANTES DE CONTINUAR:" -ForegroundColor Yellow
Write-Host "1. Asegúrate de haber creado el repositorio '$REPO_NAME' en GitHub"
Write-Host "2. Si es repositorio privado, ten listo tu Personal Access Token"
Write-Host "3. Verifica que la URL del repositorio sea correcta:"
Write-Host "   → $remote_url" -ForegroundColor White
Write-Host ""

$push_now = Read-Host "¿Deseas hacer push ahora? (s/n)"
if ($push_now -eq 's' -or $push_now -eq 'S') {
    Write-Host ""
    Write-Host "📤 Enviando archivos a GitHub..." -ForegroundColor Yellow
    
    try {
        git push -u origin main
        Write-Host ""
        Write-Host "🎉 ¡ÉXITO! Archivos subidos correctamente a GitHub" -ForegroundColor Green
        Write-Host "🔗 Repositorio disponible en: https://github.com/$GITHUB_USERNAME/$REPO_NAME" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "📋 PRÓXIMOS PASOS:" -ForegroundColor Yellow
        Write-Host "1. Ve a AWS Systems Manager → Run Command" 
        Write-Host "2. Usa el documento AWS-RunRemoteScript"
        Write-Host "3. Configura los parámetros según tu tipo de repositorio"
        Write-Host "4. ¡Ejecuta tu playbook de Ansible!"
    }
    catch {
        Write-Host ""
        Write-Host "❌ Error al hacer push. Posibles causas:" -ForegroundColor Red
        Write-Host "• El repositorio no existe en GitHub" -ForegroundColor Yellow
        Write-Host "• Credenciales incorrectas" -ForegroundColor Yellow
        Write-Host "• URL del repositorio incorrecta" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "🔧 Para hacer push manualmente:" -ForegroundColor Cyan
        Write-Host "git push -u origin main" -ForegroundColor White
    }
}
else {
    Write-Host ""
    Write-Host "📝 Para subir los archivos manualmente, ejecuta:" -ForegroundColor Cyan
    Write-Host "git push -u origin main" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Write-Host "📁 ARCHIVOS CREADOS:" -ForegroundColor Green
Write-Host "├── scripts/"
Write-Host "│   ├── webserver.yml      # Playbook Apache HTTP Server"
Write-Host "│   └── nginx-server.yml   # Playbook Nginx (alternativo)"
Write-Host "├── inventory/"
Write-Host "│   └── hosts             # Inventario de servidores"
Write-Host "├── group_vars/"
Write-Host "│   └── all.yml           # Variables globales"
Write-Host "├── ansible.cfg           # Configuración de Ansible"
Write-Host "├── README.md             # Documentación completa"
Write-Host "├── .gitignore           # Archivos a ignorar"
Write-Host "└── setup-git.ps1        # Este script"
Write-Host ""
Write-Host "🎯 ¡Proyecto Ansible Lab listo para AWS Systems Manager!" -ForegroundColor Green