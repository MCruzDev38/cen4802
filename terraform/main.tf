terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_container" "plant_care_tracker" {
  name  = "plant-care-terraform"
  image = "plant-care-tracker:ci"

env = [
  "DEPLOYMENT_ENV=terraform"
]
  ports {
    internal = 8080
    external = 8080
  }
}