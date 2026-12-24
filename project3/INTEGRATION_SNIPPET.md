Add this block to the existing root `main.tf` beside `project1` and `project2`:

```hcl
module "project3" {
  source = "./project3"
}
```

Do not add a provider or backend inside `project3`. It inherits the root provider/state.
