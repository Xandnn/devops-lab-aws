#!/bin/bash
set -e

echo "🚀 Iniciando deploy..."

echo "📦 Subindo infraestrutura com Terraform..."
cd terraform
terraform init
terraform apply -auto-approve
cd ..

echo "⏳ Aguardando EC2 iniciar..."
sleep 60

echo "⚙️ Configurando EC2 com Ansible..."
cd ansible
ansible-playbook playbooks/setup.yml
cd ..

echo "✅ Deploy finalizado com sucesso!"
