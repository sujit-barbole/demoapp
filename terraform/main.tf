terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">=2.19.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">=2.13.0"
    }
  }
}

# Kubernetes provider
provider "kubernetes" {
  config_path = pathexpand("~/.kube/config")
}

# Helm provider
provider "helm" {
  kubernetes = {
    config_path = pathexpand("~/.kube/config")
  }
}

# Create namespace
resource "kubernetes_namespace_v1" "health" {
  metadata {
    name = "health"
  }
}

# Deploy app using Helm chart
resource "helm_release" "demoapp" {
  name       = "demoapp"
  namespace = kubernetes_namespace_v1.health.metadata[0].name
  chart      = "./helm"
  values = [
    file("./helm/values.yaml")
  ]
  depends_on = [
    kubernetes_namespace_v1.health
  ]
}
