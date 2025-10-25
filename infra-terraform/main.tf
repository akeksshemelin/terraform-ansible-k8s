data "yandex_compute_image" "ubuntu" {
  family = var.image_family
}

resource "yandex_vpc_network" "vpc" {
  name = "vpc-k8s"
}

resource "yandex_vpc_gateway" "egress" {
  name = "nat-gw"
  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "rt" {
  name       = "rt-egress"
  network_id = yandex_vpc_network.vpc.id
  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.egress.id
  }
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "subnet-a"
  zone           = var.zone
  network_id     = yandex_vpc_network.vpc.id
  v4_cidr_blocks = [var.subnet_cidr]
  route_table_id = yandex_vpc_route_table.rt.id
}

resource "yandex_vpc_security_group" "sg_k8s" {
  name       = "sg-k8s"
  network_id = yandex_vpc_network.vpc.id

  ingress {
    description    = "SSH"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = var.allowed_ssh_cidrs
  }

  ingress {
    description    = "K8s API"
    protocol       = "TCP"
    port           = 6443
    v4_cidr_blocks = [var.subnet_cidr]
  }

  ingress {
    description    = "Ingress HTTP"
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description    = "Ingress HTTPS"
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description       = "All intra-SG"
    protocol          = "ANY"
    predefined_target = "self_security_group"
  }

  egress {
    description    = "Any egress"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

module "vm_master" {
  source        = "./modules/vm"
  name          = "k8s-master"
  platform_id   = var.platform_id
  zone          = var.zone
  subnet_id     = yandex_vpc_subnet.subnet.id
  sg_ids        = [yandex_vpc_security_group.sg_k8s.id]
  image_id      = data.yandex_compute_image.ubuntu.id
  cores         = 2
  memory        = 4
  disk_size_gb  = 50
  nat           = true
  ssh_username  = var.ssh_username
  ssh_public_key= var.ssh_public_key
}

module "vm_worker" {
  source        = "./modules/vm"
  name          = "k8s-app"
  platform_id   = var.platform_id
  zone          = var.zone
  subnet_id     = yandex_vpc_subnet.subnet.id
  sg_ids        = [yandex_vpc_security_group.sg_k8s.id]
  image_id      = data.yandex_compute_image.ubuntu.id
  cores         = 2
  memory        = 4
  disk_size_gb  = 60
  nat           = true
  ssh_username  = var.ssh_username
  ssh_public_key= var.ssh_public_key
}

module "vm_srv" {
  source        = "./modules/vm"
  name          = "srv"
  platform_id   = var.platform_id
  zone          = var.zone
  subnet_id     = yandex_vpc_subnet.subnet.id
  sg_ids        = [yandex_vpc_security_group.sg_k8s.id]
  image_id      = data.yandex_compute_image.ubuntu.id
  cores         = 4
  memory        = 8
  disk_size_gb  = 80
  nat           = true
  ssh_username  = var.ssh_username
  ssh_public_key= var.ssh_public_key
}
