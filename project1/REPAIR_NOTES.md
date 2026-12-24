# Repair notes

- Reformatted the Terraform HCL files to separate block bodies and nested blocks onto valid multiline structure.
- Corrected commas after variable block arguments (`type`) that were incorrectly written as argument separators.
- Kept the service-per-file layout and the four-week directory structure.
- This repair has only received a structural brace-balance check in the preparation environment. Terraform CLI was not available here, so `terraform fmt`, `terraform init`, and `terraform validate` have NOT been run. Run those locally before any plan/apply.
- Do not run `terraform apply` until the module is checked against the existing Project 4 root, especially existing CloudTrail, AWS Config recorder/delivery channel, and Terraform state.
