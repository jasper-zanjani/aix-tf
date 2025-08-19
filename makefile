.PHONY: up down

up:	main.tf
	terraform apply -auto-approve
	echo "export AIX_IP=\"$(terraform output -raw ip)\"" > .env

down:	main.tf
	terraform destroy -auto-approve
	echo "export AIX_IP=\"\"" > .env
