resource "helm_release" "argocd" {
  # release-name
  name =  "argocd"

  # helm chart repo
  repository = "https://argoproj.github.io/argo-helm"

  # chart-name
  chart = "argo-cd"

  namespace = "argocd"
  create_namespace = true
  version = "3.35.4"

  values = [file("values/argocd.yaml")]
}
