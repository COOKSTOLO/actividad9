# 📋 Ejemplos de Configuración para AWS Systems Manager

## 🔑 Parámetros para AWS-RunRemoteScript

### Para Repositorio Público (Recomendado para labs)

```json
{
  "owner": "Cookstolo",
  "repository": "ansible-lab",
  "getOptions": "branch:main",
  "path": "scripts/webserver.yml"
}
```

### Para Repositorio Privado (Con token seguro)

```json
{
  "owner": "Cookstolo",
  "repository": "ansible-lab",
  "getOptions": "branch:main", 
  "path": "scripts/webserver.yml",
  "tokenInfo": "{{ssm-secure:mySecureStringParameter}}"
}
```

### Para usar el playbook de Nginx (alternativo)

```json
{
  "owner": "Cookstolo",
  "repository": "ansible-lab",
  "getOptions": "branch:main",
  "path": "scripts/nginx-server.yml"
}
```

## 🏷️ Comandos AWS CLI (Opcionales)

### Crear parámetro seguro desde CLI
```bash
aws ssm put-parameter \
  --name "mySecureStringParameter" \
  --type "SecureString" \
  --value "ghp_tu_token_personal_aqui"
```

### Ejecutar comando desde CLI
```bash
aws ssm send-command \
  --document-name "AWS-RunRemoteScript" \
  --parameters '{
    "owner":["Cookstolo"],
    "repository":["ansible-lab"],
    "getOptions":["branch:main"],
    "path":["scripts/webserver.yml"]
  }' \
  --targets "Key=instanceids,Values=i-1234567890abcdef0"
```

### Verificar estado del comando
```bash
aws ssm get-command-invocation \
  --command-id "comando-id-aqui" \
  --instance-id "i-1234567890abcdef0"
```

## 🔧 Security Groups Requeridos

### Para la instancia EC2:
- **Puerto 22 (SSH):** Para conexión de Systems Manager
- **Puerto 80 (HTTP):** Para acceso al servidor web
- **Puerto 443 (HTTPS):** Opcional, para HTTPS

### Reglas de entrada recomendadas:
```
Type: SSH
Protocol: TCP
Port Range: 22
Source: 0.0.0.0/0 (o tu IP específica)

Type: HTTP  
Protocol: TCP
Port Range: 80
Source: 0.0.0.0/0

Type: HTTPS
Protocol: TCP  
Port Range: 443
Source: 0.0.0.0/0
```

## 🎯 IAM Roles Necesarios

### Para la instancia EC2:
Debe tener el role: `AmazonSSMManagedInstanceCore`

### Para Systems Manager:
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "ssm:SendCommand",
        "ssm:GetCommandInvocation",
        "ssm:DescribeInstanceInformation"
      ],
      "Resource": "*"
    }
  ]
}
```

## 📊 Salida Esperada del Comando

### Resultado Exitoso:
```
PLAY [Instalar servidor web Apache en EC2] ************************************

TASK [Gathering Facts] *********************************************************
ok: [ip-172-31-35-123.ec2.internal]

TASK [Actualizar repositorios del sistema] ************************************
changed: [ip-172-31-35-123.ec2.internal]

TASK [Instalar Apache HTTP Server] ********************************************
changed: [ip-172-31-35-123.ec2.internal]

TASK [Crear página HTML personalizada] ****************************************
changed: [ip-172-31-35-123.ec2.internal]

TASK [Iniciar servicio Apache] ************************************************
ok: [ip-172-31-35-123.ec2.internal]

TASK [Verificar que Apache está funcionando] **********************************
ok: [ip-172-31-35-123.ec2.internal]

TASK [Mostrar resultado de la instalación] ************************************
ok: [ip-172-31-35-123.ec2.internal] => {
    "msg": [
        "========================================",
        "🎉 INSTALACIÓN COMPLETADA EXITOSAMENTE",
        "========================================",
        "✅ Apache HTTP Server instalado y configurado",
        "✅ Servicio iniciado y habilitado para inicio automático",
        "✅ Página web personalizada creada",
        "",
        "📍 Accede a tu servidor web en:",
        "   http://18.XXX.XXX.XXX",
        "",
        "📊 Estado del servicio: Activo"
    ]
}

PLAY RECAP *********************************************************************
ip-172-31-35-123.ec2.internal : ok=7    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=1
```

## 🚨 Troubleshooting Común

### Error: "Instance not managed"
**Solución:** 
1. Verificar que la instancia tenga el role `AmazonSSMManagedInstanceCore`
2. Reiniciar el SSM Agent: `sudo systemctl restart amazon-ssm-agent`

### Error: "Repository not found" 
**Solución:**
1. Verificar que el repositorio existe en GitHub
2. Verificar el nombre de usuario y repositorio en los parámetros
3. Para repositorios privados, verificar el token

### Error: "Permission denied"
**Solución:**
1. Verificar que la instancia EC2 puede acceder a internet
2. Verificar Security Groups
3. Verificar IAM roles y políticas

### Error: "Task failed"
**Solución:**
1. Verificar logs en `/var/log/amazon/ssm/`
2. Verificar que el playbook YAML es válido
3. Verificar que la instancia tiene los permisos sudo necesarios

## 📞 Comandos de Verificación

### En la instancia EC2:
```bash
# Verificar estado del SSM Agent
sudo systemctl status amazon-ssm-agent

# Verificar estado de Apache
sudo systemctl status httpd

# Verificar que el puerto 80 está abierto
sudo netstat -tulpn | grep :80

# Ver logs de Apache
sudo tail -f /var/log/httpd/access_log
```

### Acceso web:
- `http://[IP-PUBLICA-EC2]/` - Debe mostrar la página personalizada creada por Ansible