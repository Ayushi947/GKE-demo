resource "kubernetes_deployment" "app" {
  metadata {
    name = "demo-app"
    labels = {
      app = "demo"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "demo"
      }
    }

    template {
      metadata {
        labels = {
          app = "demo"
        }
      }

      spec {
        container {
          name  = "nginx"
          image = "nginx:1.25"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "app" {
  metadata {
    name = "demo-service"
  }

  spec {
    type = "LoadBalancer"

    selector = {
      app = "demo"
    }

    port {
      port        = 80
      target_port = 80
    }
  }
}
