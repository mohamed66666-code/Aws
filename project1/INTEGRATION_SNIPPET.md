# Add Project 1 to the existing Project 4 Terraform root

1. Copy this `project1/` folder beside the existing root `main.tf`.
2. Add the following module block to the existing root `main.tf`:

```hcl
module "project1_landing_zone" {
  source = "./project1"
  # Conservative defaults are defined in project1/variables.tf.
  # Set variables explicitly in the root tfvars when ready.
}
```

3. Check root provider region and state backend. Do not add a second backend/provider in this module.
4. Confirm no CIDR overlap and no duplicate names/resources.
5. Run `terraform plan` and inspect the complete plan before apply.

For the current Project 4, keep organization trail and Config rules disabled until you inspect the existing root modules and central logging resources. Do not copy any state migration or run destroy.
