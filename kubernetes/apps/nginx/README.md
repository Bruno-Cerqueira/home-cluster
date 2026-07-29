# 🌐 NGINX Test App

Servidor web mínimo utilizado como prueba de concepto inicial para validar el enrutamiento de red externa, el controlador Ingress (Traefik) y la resolución de nombres local.

## 🚀 Despliegue

Asegúrate de haber creado el namespace correspondiente (`kubectl apply -f ../../namespace/nginx.yaml`) antes de ejecutar:

```bash
kubectl apply -f .
```

## ⚙️ Componentes

- **Deployment:** Levanta un contenedor basado en `nginx:alpine`. Utiliza un comando inyectado para reemplazar el archivo `index.html` por defecto con una respuesta de prueba simple.
- **Service:** Configurado como `ClusterIP` en el puerto `80`. No se expone directamente a la red física, delegando esa función al Ingress global.

## 🌐 Acceso

Este servicio está diseñado para ser accedido exclusivamente a través del dominio **`http://nginx.local`**.

1. Confirma que el objeto Ingress en la carpeta `infrastructure/` esté aplicado.
2. Añade la IP de tu nodo K3s a tu archivo `/etc/hosts` local:
   ```text
   <IP-NODO-K3S>   nginx.local
   ```
