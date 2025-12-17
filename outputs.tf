
output "app_ip" {
  value = kubernetes_service.hello.status[0].load_balancer[0].ingress[0].ip
}
