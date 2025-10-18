## Deployment guide from CLI with terraform install on the provision server

a. Clone the repo and go inside the top level folder.

b. Copy the example variables file and update it as required based on your dev setup
   > cp terraform.tfvars.example terraform.tfvars

c. Initialize the terraform and review the deployment plan
   > terraform init
   > terraform plan -var-file=terraform.tfvars

d. Deploy SR-IOV infrastructure
   > terraform apply -var-file=terraform.tfvars

e. To check the output
   > terraform output

f. To test the SSH connectivity
   > ssh ubuntu@$(terraform output -raw sriov_instance_ips | jq -r '.[0]')


