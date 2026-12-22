# ==============================================================================
# NAMESPACE
# ==============================================================================
apiVersion: v1
kind: Namespace
metadata:
  name: medias
---
# ==============================================================================
# SERVIÇOS (SERVICES) - Comunicação Interna e Externa
# ==============================================================================
apiVersion: v1
kind: Service
metadata:
  name: jellyfin-service
  namespace: medias
spec:
  type: NodePort
  selector:
    app: jellyfin
  ports:
    - name: http-jelly
      port: 8096
      targetPort: 8096
      nodePort: 32096 # Acesse o player via http://IP-DO-SERVIDOR:32096
---
apiVersion: v1
kind: Service
metadata:
  name: transmission-service
  namespace: medias
spec:
  type: ClusterIP # Apenas interno para segurança (Radarr/Sonarr acessam por aqui)
  selector:
    app: downloader-vpn
  ports:
    - name: http-trans
      port: 9091
      targetPort: 9091
---
apiVersion: v1
kind: Service
metadata:
  name: radarr-service
  namespace: medias
spec:
  type: NodePort
  selector:
    app: radarr
  ports:
    - name: http-radarr
      port: 7878
      targetPort: 7878
      nodePort: 32778 # Acesse via http://IP-DO-SERVIDOR:32778
---
apiVersion: v1
kind: Service
metadata:
  name: sonarr-service
  namespace: medias
spec:
  type: NodePort
  selector:
    app: sonarr
  ports:
    - name: http-sonarr
      port: 8989
      targetPort: 8989
      nodePort: 32789 # Acesse via http://IP-DO-SERVIDOR:32789
---
apiVersion: v1
kind: Service
metadata:
  name: jellyseerr-service
  namespace: medias
spec:
  type: NodePort
  selector:
    app: jellyseerr
  ports:
    - name: http-seerr
      port: 5055
      targetPort: 5055
      nodePort: 32555 # Acesse a vitrine via http://IP-DO-SERVIDOR:32555
---
# ==============================================================================
# DEPLOYMENT 1: JELLYFIN (Player de Vídeo)
# ==============================================================================
apiVersion: apps/v1
kind: Deployment
metadata:
  name: jellyfin
  namespace: medias
spec:
  replicas: 1 # Mude para 0 via comando se quiser economizar RAM
  selector:
    matchLabels:
      app: jellyfin
  template:
    metadata:
      labels:
        app: jellyfin
    spec:
      volumes:
        - name: media-raiz
          hostPath:
            path: /home/family/media
            type: Directory
      containers:
        - name: jellyfin
          image: jellyfin/jellyfin:latest
          ports:
            - containerPort: 8096
          volumeMounts:
            - name: media-raiz
              mountPath: /config
              subPath: config
            - name: media-raiz
              mountPath: /media
---
# ==============================================================================
# DEPLOYMENT 2: TRANSMISSION + PROTONVPN WIREGUARD (Sidecar)
# ==============================================================================
apiVersion: apps/v1
kind: Deployment
metadata:
  name: downloader-vpn
  namespace: medias
spec:
  replicas: 1
  selector:
    matchLabels:
      app: downloader-vpn
  template:
    metadata:
      labels:
        app: downloader-vpn
    spec:
      volumes:
        - name: media-raiz
          hostPath:
            path: /home/family/media
            type: Directory
        - name: dev-net-tun
          hostPath:
            path: /dev/net/tun
            type: CharacterDevice
      containers:
        # Container Sidecar: VPN (Gluetun)
        - name: vpn
          image: qmcgaw/gluetun:latest
          securityContext:
            capabilities:
              add: [- NET_ADMIN]
          volumeMounts:
            - name: dev-net-tun
              mountPath: /dev/net/tun
          env:
            - name: VPN_SERVICE_PROVIDER
              value: "protonvpn"
            - name: VPN_TYPE
              value: "wireguard"
            - name: WIREGUARD_PRIVATE_KEY
              value: "SUA_CHAVE_PRIVADA_DO_PROTON_AQUI" # <--- Cole sua chave aqui

        # Container Principal: Transmission (Usa a rede segura do container acima)
        - name: transmission
          image: lscr.io/linuxserver/transmission:latest
          env:
            - name: PUID
              value: "1000"
            - name: PGID
              value: "1000"
            - name: TZ
              value: "America/Sao_Paulo"
          volumeMounts:
            - name: media-raiz
              mountPath: /config
              subPath: transmission-config
            - name: media-raiz
              mountPath: /data
---
# ==============================================================================
# DEPLOYMENT 3: RADARR (Gerenciador de Filmes)
# ==============================================================================
apiVersion: apps/v1
kind: Deployment
metadata:
  name: radarr-deployment
  namespace: medias
spec:
  replicas: 1
  selector:
    matchLabels:
      app: radarr
  template:
    metadata:
      labels:
        app: radarr
    spec:
      volumes:
        - name: media-raiz
          hostPath:
            path: /home/family/media
            type: Directory
      containers:
        - name: radarr
          image: lscr.io/linuxserver/radarr:latest
          env:
            - name: PUID
              value: "1000"
            - name: PGID
              value: "1000"
            - name: TZ
              value: "America/Sao_Paulo"
          volumeMounts:
            - name: media-raiz
              mountPath: /config
              subPath: radarr-config
            - name: media-raiz
              mountPath: /data
---
# ==============================================================================
# DEPLOYMENT 4: SONARR (Gerenciador de Séries)
# ==============================================================================
apiVersion: apps/v1
kind: Deployment
metadata:
  name: sonarr-deployment
  namespace: medias
spec:
  replicas: 1
  selector:
    matchLabels:
      app: sonarr
  template:
    metadata:
      labels:
        app: sonarr
    spec:
      volumes:
        - name: media-raiz
          hostPath:
            path: /home/family/media
            type: Directory
      containers:
        - name: sonarr
          image: lscr.io/linuxserver/sonarr:latest
          env:
            - name: PUID
              value: "1000"
            - name: PGID
              value: "1000"
            - name: TZ
              value: "America/Sao_Paulo"
          volumeMounts:
            - name: media-raiz
              mountPath: /config
              subPath: sonarr-config
            - name: media-raiz
              mountPath: /data
---
# ==============================================================================
# DEPLOYMENT 5: JELLYSEERR (Vitrine de Pedidos via Celular)
# ==============================================================================
apiVersion: apps/v1
kind: Deployment
metadata:
  name: jellyseerr-deployment
  namespace: medias
spec:
  replicas: 1
  selector:
    matchLabels:
      app: jellyseerr
  template:
    metadata:
      labels:
        app: jellyseerr
    spec:
      volumes:
        - name: media-raiz
          hostPath:
            path: /home/family/media
            type: Directory
      containers:
        - name: jellyseerr
          image: fallenbagel/jellyseerr:latest
          env:
            - name: PUID
              value: "1000"
            - name: PGID
              value: "1000"
            - name: TZ
              value: "America/Sao_Paulo"
          volumeMounts:
            - name: media-raiz
              mountPath: /app/config
              subPath: jellyseerr-config
