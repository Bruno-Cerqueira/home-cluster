## 📁 Contenido Actual

- **`nginx-ingress.yaml`**: Define las reglas de enrutamiento para el controlador Traefik nativo de K3s, mapeando el dominio virtual `nginx.local` hacia el servicio de pruebas en el namespace `nginx`.
- **`[app]-ingress.yaml`**: (Añadir aquí futuros archivos) Cada aplicación que requiera un dominio HTTP/HTTPS propio tendrá su propio manifiesto de Ingress en esta carpeta para mantener la modularidad.

```bash
# Aplicar TODA la configuración de red e infraestructura de golpe
kubectl apply -f .
```
