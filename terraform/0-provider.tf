provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
  }
}

# Cloud providers often provides short-lived token
# so we need to use exec-based plugin to fetch a new token before initializing provider

# provider "helm" {
#   kubernetes = {
#     host                   = var.cluster_endpoint
#     cluster_ca_certificate = base64decode(var.cluster_ca_cert)
#     exec = {
#       api_version = "client.authentication.k8s.io/v1beta1"
#       args        = ["eks", "get-token", "--cluster-name", var.cluster_name]
#       command     = "aws"
#     }
#   }
# }
