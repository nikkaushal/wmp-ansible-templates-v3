# default:
# 	git pull
# 	ansible-playbook -i ${COMPONENT}-dev.tek-nik.com, -e ansible_user=ec2-user -e ansible_password=DevOps321 main.yml -e "COMPONENT=${COMPONENT}"

all: frontend postgres auth-service portfolio-service analytics-service

database: postgres
apps: frontend auth-service portfolio-service analytics-service

postgres:
	ansible-playbook -i postgres-dev.tek-nik.com, -e ansible_user=ec2-user -e ansible_password=DevOps321 main.yml -e "COMPONENT=postgres" -e "env=dev"
frontend:
	ansible-playbook -i frontend-dev.tek-nik.com, -e ansible_user=ec2-user -e ansible_password=DevOps321 main.yml -e "COMPONENT=frontend" -e "env=dev"
auth-service:
	ansible-playbook -i auth-service-dev.tek-nik.com, -e ansible_user=ec2-user -e ansible_password=DevOps321 main.yml -e "COMPONENT=auth-service" -e "env=dev"
portfolio-service:
	ansible-playbook -i portfolio-service-dev.tek-nik.com, -e ansible_user=ec2-user -e ansible_password=DevOps321 main.yml -e "COMPONENT=portfolio-service" -e "env=dev"
analytics-service:
	ansible-playbook -i analytics-service-dev.tek-nik.com, -e ansible_user=ec2-user -e ansible_password=DevOps321 main.yml -e "COMPONENT=analytics-service" -e "env=dev"		
