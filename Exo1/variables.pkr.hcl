variable "image_name" {
  type        = string
  default     = "ubuntu-focal"
  description = "Le nom de l'image Docker finale"
}

variable "file_content" {
  type        = string
  default     = "Voici le contenu par defaut de mon fichier exemple."
  description = "Le texte qui sera ecrit dans le fichier example.txt"
}

variable "image_tags" {
  type        = list(string)
  default     = ["latest", "v1.0.0"]
  description = "Les tags a appliquer a l'image Docker finale"
}