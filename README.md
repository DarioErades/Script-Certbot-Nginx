# 🚀 ScriptCertbot

Este script automatiza la configuración de un nuevo dominio en **Nginx** como proxy inverso y gestiona automáticamente la obtención del certificado SSL mediante **Certbot (Let's Encrypt)**.

## ✨ Características

- ✅ Comprobación automática de permisos de root.
- 🌐 Configuración instantánea de Nginx como Reverse Proxy.
- 🔒 Automatización completa con Certbot para HTTPS.
- 🔄 Redirección automática de HTTP a HTTPS.
- 🛠️ Recarga segura de Nginx tras validar la configuración.

## 📋 Requisitos Previos

Antes de usar el script, asegúrate de tener instalados los siguientes componentes en tu servidor:

- **Nginx**
- **Certbot** y su plugin para Nginx (`python3-certbot-nginx`)
- Un dominio apuntando a la IP de tu servidor.

## 🚀 Uso

Es muy sencillo. Solo necesitas clonar el repo y ejecutar el script pasando el dominio y el puerto interno de tu aplicación:

```bash
sudo ./registrardominio.sh <dominio> <puerto_interno>
```

### Ejemplo:

```bash
sudo ./registrardominio.sh mi-app.ejemplo.com 3000
```

Este comando configurará `mi-app.ejemplo.com` para que redirija todo el tráfico al puerto `3000` de tu máquina local y activará el SSL.

## ⚙️ Personalización

Por defecto, el script utiliza el correo `dario@erades.es` para las notificaciones de Certbot. Puedes cambiarlo editando la variable `EMAIL` en la línea 17 del script:

```bash
EMAIL="tu-email@ejemplo.com"
```

---
