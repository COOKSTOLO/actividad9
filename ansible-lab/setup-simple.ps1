# Script simplificado para configurar Git paso a paso
# Ejecutar cada comando individualmente si es necesario

Write-Host "🚀 CONFIGURACIÓN DE GIT PARA ANSIBLE LAB" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan
Write-Host ""

# Comandos que debes ejecutar paso a paso:
Write-Host "📋 COMANDOS A EJECUTAR:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Inicializar repositorio:" -ForegroundColor Green
Write-Host "   git init" -ForegroundColor White
Write-Host ""

Write-Host "2. Configurar usuario (si es necesario):" -ForegroundColor Green
Write-Host "   git config --global user.name `"Tu Nombre`"" -ForegroundColor White
Write-Host "   git config --global user.email `"tu@email.com`"" -ForegroundColor White
Write-Host ""

Write-Host "3. Agregar archivos:" -ForegroundColor Green
Write-Host "   git add ." -ForegroundColor White
Write-Host ""

Write-Host "4. Hacer commit:" -ForegroundColor Green
Write-Host "   git commit -m `"Initial commit: Ansible lab setup`"" -ForegroundColor White
Write-Host ""

Write-Host "5. Configurar repositorio remoto:" -ForegroundColor Green
Write-Host "   git remote add origin https://github.com/COOKSTOLO/ansible-lab.git" -ForegroundColor White
Write-Host ""

Write-Host "6. Configurar branch principal:" -ForegroundColor Green
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host ""

Write-Host "7. Subir archivos:" -ForegroundColor Green
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""

Write-Host "🔑 NOTAS IMPORTANTES:" -ForegroundColor Yellow
Write-Host "• Asegúrate de tener Git instalado" -ForegroundColor White
Write-Host "• El repositorio 'ansible-lab' debe existir en tu GitHub" -ForegroundColor White
Write-Host "• Usa tu token personal si el repo es privado" -ForegroundColor White
Write-Host ""

$continue = Read-Host "¿Quieres que intente ejecutar estos comandos automáticamente? (s/n)"

if ($continue -eq 's' -or $continue -eq 'S') {
    Write-Host ""
    Write-Host "🔄 Ejecutando comandos..." -ForegroundColor Yellow
    
    # Intentar ejecutar cada comando
    try {
        Write-Host "► git init"
        git init
        
        Write-Host "► git add ."
        git add .
        
        Write-Host "► git commit"
        git commit -m "Initial commit: Ansible lab for Activity 9 - IaC and Security"
        
        Write-Host "► git remote add origin"
        git remote add origin https://github.com/COOKSTOLO/ansible-lab.git
        
        Write-Host "► git branch -M main"
        git branch -M main
        
        Write-Host "► git push -u origin main"
        git push -u origin main
        
        Write-Host ""
        Write-Host "✅ ¡Repositorio configurado exitosamente!" -ForegroundColor Green
        
    } catch {
        Write-Host ""
        Write-Host "❌ Error durante la ejecución. Ejecuta los comandos manualmente." -ForegroundColor Red
        Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    Write-Host ""
    Write-Host "📝 Ejecuta los comandos manualmente uno por uno." -ForegroundColor Cyan
}

Write-Host ""
Write-Host "📁 ARCHIVOS LISTOS PARA SUBIR:" -ForegroundColor Green
Get-ChildItem -Recurse -File | ForEach-Object { Write-Host "  $($_.Name)" -ForegroundColor White }