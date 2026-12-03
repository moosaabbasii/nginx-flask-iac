# Nginx and Flask with Terraform

Terraform assignment Option 1 (Secure Web Application) and CI/CD project Option A (Local Docker). Terraform builds the Flask image, connects Nginx and Flask on `app-net`, and supplies Nginx with a read-only bind mount of `nginx/nginx.conf`. Nginx forwards `/` and `/health` to `flask:5000`. The only published port is Nginx on `127.0.0.1:8080`.

## Deploy, verify, and destroy

Run from the repository root with Terraform, a running Linux Docker engine, and Bash with `curl` available.

```bash
terraform version
docker version
docker ps
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
docker ps --filter network=app-net
docker network inspect app-net
./test.sh
terraform plan
terraform destroy
```

The test prints Flask's health response through Nginx and exits with status `0` on success. The second plan should report `No changes`.

## GitHub Actions

A push to `main` runs the same deployment and test on one GitHub-hosted Ubuntu runner. Terraform uses the runner's local Docker engine to build the Flask image and start both containers. The workflow verifies container networking, the configuration mount, and the proxied health response, then checks for drift and destroys the deployment. See the `Build, deploy, and test` run in the Actions tab for evidence.
