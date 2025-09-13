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

1.  **`git_repository_url`**: Set the `default` value to your repository's **HTTPS URL** (e.g., `https://github.com/your-username/your-repo.git`).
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

The application will be running and accessible at:
`https://<your_domain_name>`

### Step 8: Cleaning Up

To tear down all the AWS resources created by Terraform, run the following command from the `terraform` directory:

```bash
terraform destroy
```