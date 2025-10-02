# telebirr-integration

Standalone service for telebirr integration

## Deployment

This project uses Terraform to provision the necessary AWS infrastructure (including a static Elastic IP) and Docker to containerize and run the application. The following steps will guide you through the deployment process.

### Prerequisites

1.  **AWS Account:** You need an AWS account with permissions to create EC2 instances, IAM roles, Security Groups, and Secrets Manager secrets.
2.  **AWS CLI:** Install the [AWS CLI](https://aws.amazon.com/cli/) and configure it with your credentials (`aws configure`).
3.  **Terraform:** Install [Terraform](https://learn.hashicorp.com/tutorials/terraform/install-cli).
4.  **Git:** You need Git installed to clone the repository.

### Step 1: Create a GitHub App

1.  Go to your GitHub settings and navigate to **Developer settings** > **GitHub Apps**.
2.  Click **New GitHub App**.
3.  **GitHub App name:** Give your app a name (e.g., "EC2 Deployer").
4.  **Homepage URL:** You can enter any URL, for example, the URL of your repository.
5.  **Webhook:** You can leave this disabled for now.
6.  **Repository permissions:**
    *   **Contents:** Set to **Read-only**.
7.  **Where can this GitHub App be installed?** Select **Only on this account**.
8.  Click **Create GitHub App**.

After you create the app, you will be redirected to the app's page. Make a note of the **App ID** (you'll need it later).

### Step 2: Generate a Private Key

1.  On your GitHub App's page, scroll down to the **Private keys** section.
2.  Click **Generate a private key**.
3.  This will download a `.pem` file. This is your private key. **Treat this file like a password and keep it secure.**

### Step 3: Install the GitHub App

1.  On your GitHub App's page, go to the **Install App** tab.
2.  Click **Install** next to your account name or the organization where the repository is located.
3.  Select **Only select repositories** and choose your `telebirr-integration` repository.
4.  Click **Install**.

**Note:** If the repository is in an organization, you may need to request that an organization owner install the app for you. Alternatively, you can create the GitHub App directly under the organization's settings if you have the necessary permissions.

### Step 4: Store Secrets in AWS Secrets Manager

The application requires three secrets to be stored in AWS Secrets Manager:

1.  **GitHub App ID:**
    *   Create a new secret in the AWS Secrets Manager console.
    *   Choose "Other type of secret".
    *   In the "Plaintext" tab, enter the **App ID** of your GitHub App.
    *   Give the secret a name (e.g., `github-app-id`).

2.  **GitHub App Private Key:**
    *   Create another new secret.
    *   Choose "Other type of secret".
    *   In the "Plaintext" tab, paste the entire content of the `.pem` file you downloaded when you generated the private key.
    *   Give the secret a name (e.g., `github-app-private-key`).

3.  **Telebirr Credentials:**
    *   Create another secret, this time for your Telebirr credentials.
    *   The secret should be a JSON object with the following keys:
        ```json
        {
          "TELEBIRR_FABRIC_APP_ID": "your_fabric_app_id",
          "TELEBIRR_APP_SECRET": "your_app_secret",
          "TELEBIRR_MERCHANT_APP_ID": "your_merchant_app_id",
          "TELEBIRR_SHORT_CODE": "your_short_code",
          "TELEBIRR_PRIV_KEY": "your_private_key"
        }
        ```
    *   The default name for this secret is `telebirr`. If you use a different name, you will need to update the `telebirr_secrets` variable in Terraform.

### Step 5: Configure Terraform Variables

Navigate to the `terraform` directory and edit the `variables.tf` file.

1.  **`git_repository_url`**: Set the `default` value to your repository's **HTTPS URL** (e.g., `your-username/your-repo.git`).
2.  **`github_app_id_secret_name`**: Set the `default` value to the name of the secret you created for the GitHub App ID.
3.  **`github_app_private_key_secret_name`**: Set the `default` value to the name of the secret you created for the GitHub App private key.
4.  **`ssh_location`**: For enhanced security, change the default `0.0.0.0/0` to your own IP address with a `/32` suffix (e.g., `"1.2.3.4/32"`). This restricts SSH access to your machine.
5.  Review other variables like `aws_region` and `instance_type` and adjust if necessary.

### Step 6: Deploy the Infrastructure

1.  Navigate to the `terraform` directory:
    ```bash
    cd terraform
    ```
2.  Initialize Terraform:
    ```bash
    terraform init
    ```
3.  Apply the configuration to create the AWS resources:
    ```bash
    terraform apply
    ```
4.  Terraform will show you a plan and ask for confirmation. Type `yes` to proceed.

### Step 7: Accessing the Application

Once the deployment is complete, Terraform will output the static public IP address of the EC2 instance (`instance_public_ip`).
You will need to ssh into the ec2 server to spin up the container with docker compose after Step 8 TLS certificate are installed
After that, the application will be running and accessible at:
`http://<instance_public_ip>`

### CloudWatch Logging

- Overview: The app sends logs to Amazon CloudWatch Logs via the Watchtower handler in `telebirr_client/logging_config.py`, and also prints to stdout.
- Log Group: Terraform creates a log group named `${var.project_name}-lg` and passes that exact name to the instance as `CLOUDWATCH_LOG_GROUP`. By default, this is `telebirr-client-lg`.
- Log Stream: The container receives `CLOUDWATCH_LOG_STREAM` (default: `app`). The app will create the stream automatically if it does not exist.
- Environment wiring:
  - `terraform/main.tf` passes the log group/stream into the user data template.
  - `terraform/user-data.sh` writes `CLOUDWATCH_LOG_GROUP` and `CLOUDWATCH_LOG_STREAM` into `/etc/environment`.
  - `docker-compose.yml` forwards these env vars into the container.
- IAM: The EC2 role has permissions for `logs:CreateLogStream`, `logs:PutLogEvents`, and `logs:DescribeLogStreams` scoped to the created log group.

Troubleshooting

- Invalid endpoint (e.g., `https://logs..amazonaws.com`): Ensure `AWS_REGION` is set in the container (user data exports it), or that the instance/containers can access IMDSv2. Terraform sets `http_put_response_hop_limit = 2` to allow IMDS over Docker bridge networking.
- AccessDenied on PutLogEvents: Make sure `CLOUDWATCH_LOG_GROUP` matches the Terraform-created group name, and your role policy references that group. The default setup already aligns these.
- Local development without AWS creds: The app still runs and logs to stdout; CloudWatch delivery may warn. Set `AWS_REGION` and credentials locally if you want logs in CloudWatch during local runs.

### Step 8: TLS Certificate (Manual)

Because the Route53 hosted zone is managed in a different AWS account, this project does not auto-provision certificates. Bootstrap brings the app up on plain HTTP (port 8000). Use one of the following manual methods to issue a certificate on the EC2 instance, then enable HTTPS.

Option A — Manual DNS-01 (no open ports required)

- SSH to the EC2 instance.
- Install or use the packaged Certbot:
  - `sudo certbot certonly --manual --preferred-challenges dns -d <your_domain> --agree-tos -m todd@wetruck.ai --no-eff-email`
- Certbot will print a TXT record (`_acme-challenge.<your_domain>`). Create that TXT record in the hosted zone where your domain is managed (in the other AWS account). Wait for DNS to propagate, then continue in Certbot.
- After success, your certs are at `/etc/letsencrypt/live/<your_domain>/{fullchain.pem,privkey.pem}`.

Auto-renewal

- Pure manual DNS-01 cannot auto-renew without API access to your DNS provider. Set a reminder to repeat the issuance every ~60–75 days, or establish cross-account Route53 access to automate.
- Alternatively, you can use Certbot manual hooks to automate DNS updates if you have API access to Route53 in the hosted-zone account. See below.

### Optional (Manual): Automated DNS-01 via Certbot Manual Hooks (Route53)

If your Route53 hosted zone is in a separate AWS account, you can still automate DNS-01 by having the EC2 instance assume a role in that account from within Certbot’s manual auth/cleanup hooks.

Quick path (when CERTBOT_AWS_ROLE_ARN is set)

- If `echo $CERTBOT_AWS_ROLE_ARN` prints a value (and `DOMAIN_NAME` is set), you can use the wrapper scripts:

```
cd /home/ubuntu/app
bash scripts/certbot-issue.sh        # one-time issuance or force reissue with --force-renewal in the script
bash scripts/certbot-renew.sh        # ad-hoc renew + nginx reload
```

The scripts read `DOMAIN_NAME`, `HZ_ID`, and `CERTBOT_AWS_ROLE_ARN` from `/etc/environment`, assume the Route53 role if provided, and run Certbot with the DNS hooks.

1) Provide credentials/role and Zone ID (if not already set)

- Set the hosted zone ID and (optionally) the cross-account role ARN on the EC2 host:

```
echo 'HZ_ID=<Zxxxxxxxxxxxxx>' | sudo tee -a /etc/environment
echo 'CERTBOT_AWS_ROLE_ARN=arn:aws:iam::<HOSTED_ZONE_ACCOUNT_ID>:role/<acme-route53-role>' | sudo tee -a /etc/environment
source /etc/environment
```

2) Use the provided hook scripts for issuance

- Hooks live in the repo:
  - `scripts/certbot-auth.sh` – creates the `_acme-challenge` TXT
  - `scripts/certbot-cleanup.sh` – removes the TXT

- Issue or renew non-interactively:

```
sudo CERTBOT_AWS_ROLE_ARN="$CERTBOT_AWS_ROLE_ARN" HZ_ID="$HZ_ID" \
  certbot certonly \
  --manual --preferred-challenges dns \
  --manual-auth-hook /home/ubuntu/app/scripts/certbot-auth.sh \
  --manual-cleanup-hook /home/ubuntu/app/scripts/certbot-cleanup.sh \
  -d "$DOMAIN_NAME" --agree-tos -m you@example.com --no-eff-email --manual-public-ip-logging-ok --non-interactive
```
- Dry run renew:
```
sudo CERTBOT_AWS_ROLE_ARN="$CERTBOT_AWS_ROLE_ARN" CERTBOT_AWS_EXTERNAL_ID="$CERTBOT_AWS_EXTERNAL_ID" HZ_ID="$HZ_ID" certbot renew --dry-run --manual-auth-hook "bash /home/ubuntu/app/scripts/certbot-auth.sh" --manual-cleanup-hook "bash /home/ubuntu/app/scripts/certbot-cleanup.sh" --deploy-hook "docker compose -f /home/ubuntu/app/docker-compose.yml exec -T nginx nginx -s reload"
```
3) Configure unattended renewals

- Certbot records the hooks in the renewal config for the certificate, so `certbot renew` reuses them.
- If you originally issued the cert manually (without hooks) and see: "manual plugin is not working; an authentication script must be provided", re-issue once with hooks to update the renewal config:

```
cd /home/ubuntu/app
bash scripts/certbot-issue.sh --force-renewal
```

After that, `bash scripts/certbot-renew.sh` and the systemd timer will work non-interactively.
- Create a systemd timer to run renew daily and reload nginx when a cert changes:

Create `/etc/systemd/system/certbot-renew.service` (uses DNS-01 hooks and your env):

```
[Unit]
Description=Renew Let's Encrypt certificates (DNS-01 hooks)
After=network-online.target docker.service
Wants=network-online.target

[Service]
Type=oneshot
EnvironmentFile=/etc/environment
WorkingDirectory=/home/ubuntu/app
ExecStart=/usr/bin/env bash -lc '/home/ubuntu/app/scripts/certbot-renew.sh'
```

Create `/etc/systemd/system/certbot-renew.timer`:

```
[Unit]
Description=Daily certbot renewal

[Timer]
OnCalendar=daily
RandomizedDelaySec=1h
Persistent=true

[Install]
WantedBy=timers.target
```

Enable and test:

```
sudo systemctl daemon-reload
sudo systemctl enable --now certbot-renew.timer
sudo systemctl list-timers | grep certbot
```

Tip: Disable the stock certbot.timer to avoid running two schedulers:

```
sudo systemctl disable --now certbot.timer || true
```

Note: Replace placeholders above as appropriate. The hooks will assume the specified role (if provided) to change Route53 records in the hosted-zone account, then clean up after validation.
- If you prefer automated renewals without DNS access, you can temporarily open port 443 to the internet during renewal windows and use TLS-ALPN-01 with the snap version of Certbot:
  - `sudo snap install core; sudo snap refresh core`
  - `sudo snap install --classic certbot; sudo ln -s /snap/bin/certbot /usr/bin/certbot`
  - Stop the app (to free port 443), renew with `sudo certbot certonly --standalone --preferred-challenges tls-alpn-01 -d <your_domain>` and then `docker compose up -d` again. Remember to restore your stricter security group after renewal.


### Step 9: Deploy

To tear down all the AWS resources created by Terraform, run the following command from the `terraform` directory:

```bash
cd app
docker compose up -d
```

### Step 10: Cleaning Up

To tear down all the AWS resources created by Terraform, run the following command from the `terraform` directory:

```bash
terraform destroy
```

### Local test
```bash
poetry install
```
```bash
TELEBIRR_SECRETS=telebirr AWS_REGION=us-east-1 poetry run python telebirr_test.py
```
### Test payment url
```bash
python -m http.server 8000
```

### Deploy updated code
cd /home/ubuntu/app
bash scripts/deploy.sh