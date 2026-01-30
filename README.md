
# DevOps Lab AWS 🚀 #

Esse é um projeto de estudo prático onde eu montei uma infraestrutura automatizada na AWS, usando Terraform e Ansible, e fiz o deploy de uma aplicação em Kubernetes (K3s) rodando em uma EC2.

A ideia aqui foi simular um cenário real de DevOps, desde subir a infra até publicar a aplicação funcionando.

# 🎯 Qual é a ideia do projeto? #

Automatizar tudo o que normalmente daria trabalho manual:

Subir uma EC2 na AWS com Terraform

Configurar a máquina automaticamente com Ansible

Instalar Docker e K3s

Subir uma aplicação Kubernetes (Nginx)

Acessar a aplicação direto pelo navegador

Tudo versionado em código, seguindo o conceito de Infraestrutura como Código (IaC).

## 🛠️ O que foi usado ? ##

AWS (EC2, Security Group, VPC)

Terraform

Ansible

Docker

K3s

Kubernetes

Nginx

Linux (Debian)

Git
---


## 📂 Estrutura do projeto ##

devops-lab-aws/
├── terraform
├── ansible        
├── k8s
├── README.md
└── deploy.sh

## 🚀 Como rodar o projeto ##

SIGA PASSO A PASSO AS INSTRUÇÕES ABAIXO !!

# 1. Subir a infraestrutura na AWS# 

Primeiro, entre na pasta do Terraform:

cd terraform
terraform init
terraform apply


No final, o Terraform vai mostrar o IP público da EC2.
Você vai precisar dele nos próximos passos.

# 2. Ajustar o inventory do Ansible # 

Edite o arquivo:

ansible/inventory/inventory.ini


Coloque o IP da EC2 lá, por exemplo:

[ec2]
<IP_PUBLICO_EC2> ansible_user=admin ansible_ssh_private_key_file=~/.ssh/Debian.pem

# 3. Configurar a EC2 com Ansible # 

Agora é só rodar o playbook:

cd ansible
ansible-playbook playbooks/setup.yml


Esse passo:

atualiza o sistema

instala Docker

instala o K3s

sobe o Nginx no Kubernetes

# 4. Fazer o deploy da aplicação #

Copie o manifesto Kubernetes para a EC2:

scp -i ~/.ssh/Debian.pem k8s/app.yaml admin@<IP_PUBLICO_EC2>:/home/admin/app.yaml


Entre na EC2:

ssh -i ~/.ssh/Debian.pem admin@<IP_PUBLICO_EC2>


E aplique o manifesto:

sudo kubectl apply -f /home/admin/app.yaml

# 5. Testar se funcionou #

Veja os serviços no cluster:

sudo kubectl get svc


O Nginx vai estar exposto via NodePort.
Acesse no navegador:

http://<IP_PUBLICO_EC2>:<PORTA>


Se a página padrão do Nginx aparecer, deu tudo certo 🚀
