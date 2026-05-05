output "webapp_url" {
  description = "Default hostname of the deployed Linux Web App."
  value       = module.app.default_hostname
}
