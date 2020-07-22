Low Risk Project Template. Version 0.1
- basic firewall rules applied

To use, copy template to new directory.
    cp template-low test-03
    cd test-03
Edit the terraform.tfvars
    vim terraform.tfvars
    project_name = "test-03"
    group_name   = "test-03@g-groups.yoursite.edu"
    add budget tracking tags
terraform init (needs version 12 or newer)
terraform validate 
terraform plan - look for breaking issues
terraform apply

