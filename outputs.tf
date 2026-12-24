output "cluster_context" {
  description = "kubectl context name for the local cluster"
  value       = "kind-${var.cluster_name}"
}

output "argocd_release_status" {
  description = "Helm release status for Argo CD"
  value       = helm_release.argocd.status
}