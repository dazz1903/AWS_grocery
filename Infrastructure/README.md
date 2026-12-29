# GroceryMate infrastructure

This Terraform configuration manages the existing Week 6 AWS resources in
eu-north-1. The import blocks identify resources in the school AWS account.

Supply the existing CIDRs in a local, ignored terraform.tfvars file. The
grocerymate_ingress_cidrs object has alb_http, app_http, and app_ssh keys.
Review the plan against the existing AWS resources before applying it.

The Application Load Balancer, listener, target group, and EC2 attachment are
disabled by default. To review their deployment, run:

    terraform plan -var="enable_grocerymate_alb=true"

Applying that plan provisions a metered load balancer. The same setting must
be supplied on subsequent plans to keep it managed after deployment.
