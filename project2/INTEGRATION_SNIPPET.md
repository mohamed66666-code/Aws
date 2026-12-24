# Add to the root Project 4 `main.tf`

```hcl
module "project2" {
  source = "./project2"
}
```

The child module has safe defaults. To customize it, create root variables or pass literal values in this block. Do not add a second provider/backend block inside `project2`.
