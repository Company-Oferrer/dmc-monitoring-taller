
# Trabajo Práctico – AKS con Terraform, Prometheus, Grafana y Logs

---

## Tecnologías utilizadas
- Azure
- Azure Kubernetes Service (AKS)
- Terraform
- Kubernetes
- Helm
- Prometheus
- Grafana
- Loki + Promtail
- Contenedor `nginxdemos/hello`

---

## Estructura del proyecto

```
tp-aks-terraform/
├── main.tf
├── outputs.tf
└── README.md
```

---

## Infraestructura creada
- Resource Group en Azure
- Clúster AKS (1 nodo)
- Deployment de aplicación de ejemplo
- Service tipo LoadBalancer
- Stack de monitoreo (Prometheus + Grafana)
- Stack de logs (Loki + Promtail)

---

## Despliegue de la infraestructura (Terraform)

### Inicializar Terraform
```bash
terraform init
```

### Ver el plan de ejecución
```bash
terraform plan
```

### Crear la infraestructura
```bash
terraform apply
```

### Obtener la IP pública de la aplicación
```bash
terraform output app_ip
```

Acceso:
```
http://<IP_PUBLICA>
```

---

## Instalación de Prometheus y Grafana (Helm)

### Agregar repositorio
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
```

### Crear namespace
```bash
kubectl create namespace monitoring
```

### Instalar stack de monitoreo
```bash
helm install monitoring prometheus-community/kube-prometheus-stack   --namespace monitoring
```

---

## Acceso a Grafana

### Obtener contraseña
```bash
kubectl get secret -n monitoring monitoring-grafana   -o jsonpath="{.data.admin-password}" | base64 --decode
```

Usuario:
```
admin
```

### Acceso por port-forward
```bash
kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
```

URL:
```
http://localhost:3000
```

---

## Dashboards utilizados en Grafana
- Kubernetes / Nodes (CPU y RAM de nodos)
- Kubernetes / Pods (CPU y RAM por pod)
- Estado de Pods (Running, Restarts, etc.)
