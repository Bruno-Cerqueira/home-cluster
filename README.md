# ☸️ K3s Home Lab Playground

Un laboratorio local de Kubernetes (K3s) diseñado para experimentar con despliegues declarativos, redes internas, imágenes personalizadas de Docker y automatización de infraestructura.

## 📂 Estructura del Repositorio

```text
.
├── apps/                 # Aplicaciones y cargas de trabajo (Workloads)
│   ├── emulators/            # Entorno de juegos
interactivo (NodePort)
│   └── medias/            # Entorno de media
interactivo (NodePort)
│   └── nginx/            # Servidor de pruebas web simple (ClusterIP)
├── docker-images/        # Código fuente e imágenes personalizadas locales
├── docs/                 # Guías de arquitectura, notas y troubleshooting
├── infrastructure/       # Configuración del clúster (Ingress, Red, Terraform)
└── namespace/            # Definición y aislamiento de entornos en K8s
```

## 🚀 Arquitectura de Red y Acceso

El clúster expone sus servicios mediante dos estrategias distintas:

1. **A través de Ingress (Traefik):** Utilizado por el entorno **NGINX**. Permite el acceso estético mediante el dominio local `http://nginx.local` en el puerto estándar 80/443. Requiere configuración del archivo `hosts`.
2. **A través de NodePort:** Utilizado por el entorno **Games**. Expone los contenedores directamente mapeando un puerto físico del servidor K3s (rango 30000-32767).

## 🛠️ Flujo de Despliegue General

Para levantar el laboratorio completo desde cero, los componentes deben aplicarse en el siguiente orden lógico:

1. **Namespaces:** Creación del aislamiento lógico del clúster.
2. **Infrastructure:** Configuración de enrutamiento (Ingress) y base del sistema.
3. **Apps:** Despliegue de las aplicaciones funcionales (NGINX y Games).

> 📝 _Cada carpeta interna contiene su propio archivo `README.md` detallado con los comandos de instalación, configuración y solución de problemas específicos de cada componente._
