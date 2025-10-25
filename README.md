# 🚀 Проект: Kubernetes-инфраструктура (Terraform + Ansible)

## 📘 Описание
Инфраструктура создаётся в **Yandex.Cloud** и включает:
- кластер Kubernetes из 2 ВМ (`k8s-master`, `k8s-worker`);
- сервер `srv` для мониторинга, логов и CI/CD;
- автоматическую установку и настройку Kubernetes через **Ansible**.

## ⚙️ Технологии
Terraform, Ansible, Yandex.Cloud, Kubernetes, Calico, Metrics Server, Ingress NGINX.

## 🚀 Развёртывание

### 1️⃣ Подготовка инфраструктуры
```bash
cd infra-terraform
terraform init -backend-config=backend.hcl
terraform apply -auto-approve

terraform output -raw ansible_inventory_ini > ../infra-ansible/inventory/hosts.ini
cd ../infra-ansible

ansible -i inventory/hosts.ini all -m ping
ansible-playbook -i inventory/hosts.ini site.yml

ssh ubuntu@<MASTER_IP>
kubectl get nodes -o wide
kubectl get pods -A
