# 📦 Custom Docker Images

Espacio dedicado al desarrollo, almacenamiento de Dockerfiles y empaquetado de imágenes personalizadas para las cargas de trabajo de este laboratorio.

## 🛠️ Flujo de Trabajo Local

Cuando realices modificaciones en el `Dockerfile`, debes compilar la imagen de forma local.

```bash
# 1. Construir la imagen
docker build -t tu-registro-local/mi-imagen-custom:1.0 .
```

## 🔄 Importación en K3s

Si no utilizas un registro de imágenes externo (como Docker Hub o GitHub Packages), debes inyectar la imagen directamente en el motor de contenedores de tu nodo K3s para que los pods puedan encontrarla:

```bash
# 2. Exportar a un archivo tar
docker save tu-registro-local/mi-imagen-custom:1.0 > mi-imagen.tar

# 3. Enviar imagen al server
scp mi-imagen.tar server@<IP_SERVER>:/home/user/

# 3. Importar en el backend de K3s (ejecutar en el servidor K3s)
sudo k3s ctr images import mi-imagen.tar
```

Modifica el campo `image:` en los archivos `deployment.yaml` de tus aplicaciones para que coincida exactamente con la etiqueta utilizada aquí.
