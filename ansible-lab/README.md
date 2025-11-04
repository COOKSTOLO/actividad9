# 📋 Ansible Lab - Actividad 9: IaC y Seguridad

> **Objetivo:** Implementar Infrastructure as Code (IaC) usando Ansible para configurar servidores web en AWS EC2, ejecutado a través de AWS Systems Manager.

## 🏗️ Estructura del Proyecto

```
ansible-lab/
├── scripts/
│   ├── webserver.yml          # Playbook principal (Apache)
│   └── nginx-server.yml       # Playbook alternativo (Nginx)
├── inventory/
│   └── hosts                  # Inventario de servidores
├── group_vars/
│   └── all.yml               # Variables globales
├── ansible.cfg               # Configuración de Ansible
├── README.md                 # Este archivo
└── setup-git.ps1            # Script para configurar Git
```

## 🚀 Pasos para la Actividad

### 1️⃣ **Preparar el Repositorio de GitHub**

#### Opción A: Repositorio Público (Más fácil)
```bash
# Crear repositorio público en GitHub llamado "ansible-lab"
# No requiere token de acceso
```

#### Opción B: Repositorio Privado
```bash
# 1. Crear repositorio privado en GitHub llamado "ansible-lab"
# 2. Generar Personal Access Token en GitHub
# 3. Configurar token seguro en AWS Systems Manager
```

### 2️⃣ **Configurar Token Seguro en AWS (Solo para repo privado)**

1. Ir a **AWS Systems Manager Console** → **Parameter Store**
2. **Create parameter** con estos valores:
   - **Name:** `mySecureStringParameter`
   - **Type:** `SecureString`
   - **Value:** `[Tu GitHub Personal Access Token]`
3. Hacer clic en **Create parameter**

### 3️⃣ **Subir Archivos al Repositorio**

Ejecutar el script `setup-git.ps1` o manualmente:

```powershell
# Navegar al directorio del proyecto
cd "C:/Users/Aleks/OneDrive/Fotos/tareas 4semstre/iac y seguridad/actividad9/ansible-lab"

# Inicializar repositorio Git
git init

# Agregar todos los archivos
git add .

# Hacer commit inicial
git commit -m "Initial commit: Ansible lab setup"

# Configurar repositorio remoto (reemplazar 'Cookstolo' con tu usuario)
git remote add origin https://github.com/Cookstolo/ansible-lab.git

# Subir archivos
git branch -M main
git push -u origin main
```

### 4️⃣ **Ejecutar Playbook desde AWS Systems Manager**

1. Ir a **AWS Systems Manager Console** → **Run Command**
2. Seleccionar documento: **`AWS-RunRemoteScript`**
3. En **Command parameters**, usar:

#### Para Repositorio Público:
```json
{
  "owner": "Cookstolo",
  "repository": "ansible-lab",
  "getOptions": "branch:main",
  "path": "scripts/webserver.yml"
}
```

#### Para Repositorio Privado:
```json
{
  "owner": "Cookstolo",
  "repository": "ansible-lab", 
  "getOptions": "branch:main",
  "path": "scripts/webserver.yml",
  "tokenInfo": "{{ssm-secure:mySecureStringParameter}}"
}
```

4. En **Targets**, seleccionar tu instancia EC2
5. Hacer clic en **Run**

## 📁 Descripción de Archivos

### 🔧 **scripts/webserver.yml**
- **Propósito:** Playbook principal que instala Apache HTTP Server
- **Funciones:**
  - ✅ Instala Apache en CentOS/RHEL/Amazon Linux y Ubuntu/Debian
  - ✅ Crea página web personalizada con información del sistema
  - ✅ Configura inicio automático del servicio
  - ✅ Abre puerto 80 en firewall
  - ✅ Verifica funcionamiento del servidor

### ⚡ **scripts/nginx-server.yml**
- **Propósito:** Playbook alternativo que instala Nginx
- **Funciones:**
  - ✅ Instala Nginx con configuración optimizada
  - ✅ Aplica headers de seguridad HTTP
  - ✅ Crea página web moderna y responsiva
  - ✅ Configura logs personalizados
  - ✅ Valida configuración antes de iniciar servicio

### 📋 **inventory/hosts**
- **Propósito:** Define los servidores objetivo
- **Uso:** Configurar IPs y credenciales de las instancias EC2

### ⚙️ **ansible.cfg**
- **Propósito:** Configuración global de Ansible
- **Incluye:** Timeouts, logs, autenticación, paralelismo

### 🔄 **group_vars/all.yml**
- **Propósito:** Variables compartidas entre playbooks
- **Contiene:** Configuración de puertos, seguridad, personalización

## 🎯 Comandos para Ejecutar Localmente (Opcional)

Si tienes Ansible instalado localmente:

```bash
# Ejecutar playbook de Apache
ansible-playbook -i inventory/hosts scripts/webserver.yml

# Ejecutar playbook de Nginx
ansible-playbook -i inventory/hosts scripts/nginx-server.yml

# Verificar conectividad
ansible -i inventory/hosts all -m ping

# Verificar sintaxis del playbook
ansible-playbook scripts/webserver.yml --syntax-check
```

## ✅ Verificación del Resultado

### Resultado Esperado en AWS Systems Manager:
```
TASK [Instalar Apache HTTP Server] ***
changed: [ip-172-31-xx-xx.ec2.internal]

TASK [Crear página HTML personalizada] ***
changed: [ip-172-31-xx-xx.ec2.internal]

TASK [Iniciar servicio Apache] ***
ok: [ip-172-31-xx-xx.ec2.internal]

PLAY RECAP ***
ip-172-31-xx-xx.ec2.internal : ok=8 changed=3 unreachable=0 failed=0
```

### Acceso al Servidor Web:
- **URL:** `http://[IP-DE-TU-EC2]`
- **Puerto:** 80
- **Contenido:** Página personalizada con información del sistema

## 📸 Evidencias para Entregar

1. ✅ **Captura del repositorio GitHub** con todos los archivos
2. ✅ **Captura de AWS Systems Manager** mostrando el comando ejecutándose
3. ✅ **Captura del resultado/output** del comando en AWS
4. ✅ **Captura de la página web** funcionando en el navegador
5. ✅ **Captura del Parameter Store** (si usaste repositorio privado)

## 🔧 Troubleshooting

### Problema: "No se puede conectar a la instancia"
- ✅ Verificar que el Security Group permita SSH (puerto 22)
- ✅ Verificar que la clave privada sea correcta
- ✅ Verificar que la instancia esté en estado "running"

### Problema: "Permission denied"
- ✅ Verificar usuario correcto (ec2-user, ubuntu, centos)
- ✅ Verificar permisos de la clave privada (chmod 400)

### Problema: "Playbook fails"
- ✅ Verificar sintaxis YAML
- ✅ Revisar logs en AWS Systems Manager
- ✅ Verificar que la instancia tenga acceso a internet

## 📚 Referencias

- [Ansible Documentation](https://docs.ansible.com/)
- [AWS Systems Manager](https://docs.aws.amazon.com/systems-manager/)
- [Infrastructure as Code Best Practices](https://aws.amazon.com/what-is/iac/)

---
**👨‍💻 Desarrollado para:** Actividad 9 - IaC y Seguridad  
**📅 Fecha:** Noviembre 2025  
**🔧 Herramientas:** Ansible, AWS Systems Manager, GitHub