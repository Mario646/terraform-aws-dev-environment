🧾 README.md
# 🚀 Terraform AWS Dev Environment Project

This project provisions a **development environment on AWS EC2** using **Terraform**, and integrates it with **Visual Studio Code (VSCode)** for remote development.  
It’s based on a **MoreThanCertified Terraform course project** and demonstrates real-world Infrastructure as Code (IaC) practices.

---

## 🧰 Project Overview

The project automates the setup of a developer environment by:

- Creating an **AWS EC2 instance** as the development host.
- Using **Terraform** to define and provision infrastructure.
- Automatically configuring SSH access between VSCode and the EC2 instance.
- Managing credentials securely without hardcoding sensitive data.
- Generating a PowerShell configuration to streamline SSH connection.

---

## 📁 Project Structure



Terraform/
│
├── main.tf # Main Terraform configuration file
├── variables.tf # Defines input variables (e.g., host OS)
├── output.tf # Displays public IP of the dev instance after deployment
├── ss-config.tpl # SSH configuration template
├── terraform.lock.hcl # Dependency lock file for Terraform providers
└── README.md # Project documentation (this file)


---

## ⚙️ How It Works

1. **Infrastructure Provisioning**
   - `main.tf` defines the EC2 instance, key pair, and security group.
   - Terraform provisions everything on AWS using your credentials.

2. **SSH Configuration**
   - `ss-config.tpl` is a PowerShell template that generates an SSH config file:
     ```bash
     Host ${hostname}
          HostName ${hostname}
          User ${user}
          IdentityFile ${identityfile}
     ```
   - This allows VSCode to connect to your EC2 instance securely.

3. **Outputs**
   - The `output.tf` file returns the **public IP address** of your EC2 instance.

4. **Variables**
   - The `variables.tf` file sets defaults, such as the developer’s host OS.

---

## 🧩 Commands Used

Initialize Terraform:
```bash
terraform init


Validate the configuration:

terraform validate


Deploy the environment:

terraform apply


Destroy the environment:

terraform destroy

🔐 Security Notes

No SSH keys or AWS credentials are hardcoded.

The .ssh/config is auto-generated locally and should not be committed to GitHub.

The terraform.lock.hcl file is safe to commit — it ensures consistent provider versions.

💻 Tools Used

Terraform

AWS EC2

Visual Studio Code (Remote SSH extension)

PowerShell

Git & GitHub

🧠 Key Learnings

How to use Terraform to automate AWS infrastructure provisioning.

Managing outputs and variables effectively.

Secure SSH connection automation via templates.

Integrating Terraform projects with VSCode for real-world DevOps workflows.

📜 Credits

This project is inspired by the MoreThanCertified Terraform course, focusing on practical DevOps skills with AWS and VSCode.

📎 Author

Mario Abudey
🎓 Student | 🌩️ Aspiring DevOps Engineer | 🇬🇭 Ghana
📧 edemmario17@gmail.com
🔗 https://github.com/Mario646
