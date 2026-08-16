# Azure Platform Landing Zone

A modular Azure platform foundation built with **Terraform** and **Azure DevOps**, providing reusable infrastructure components for networking, governance, access control, monitoring, FinOps, resource protection, and environment-based Azure deployments.

The project demonstrates a practical approach to building an Azure platform using **Infrastructure as Code**, reusable Terraform modules, Management Group governance, environment separation, CI/CD automation, and cloud cost controls.

## 🏗️ Architecture

```text
                         Azure Platform
                              │
                    Management Group
                              │
             ┌────────────────┼────────────────┐
             │                │                │
          Policies           RBAC            Platform
             │                │                │
      ┌──────┴──────┐         │       ┌───────┼────────┐
      │             │         │       │       │        │
 CostCenter     Allowed      Reader  Network Monitoring FinOps
    Tag          Regions              │          │        │
                                      │          │        │
                               ┌──────┴──────┐   │    Budget
                               │             │   │    Alerts
                            Hub VNet    Dev Spoke   │
                               │          VNet      │
                               └── Peering ─────────┘
```

## 🎯 Objectives

* Provision Azure platform infrastructure using Terraform
* Build reusable and modular infrastructure components
* Separate Development and Production environments
* Establish Management Group-level governance
* Implement a Hub-Spoke network foundation
* Apply consistent tagging and regional governance
* Implement Management Group-level RBAC
* Establish centralized Log Analytics monitoring
* Implement subscription-level FinOps controls
* Protect critical resources from accidental deletion
* Automate infrastructure workflows using Azure DevOps
* Enable AI-assisted Azure cost analysis

## 🧩 Repository Structure

```text
azure-platform-landingzone/
│
├── environments/
│   ├── dev/
│   └── prod/
│
├── modules/
│   ├── finops/
│   ├── locks/
│   ├── monitoring/
│   ├── networking/
│   ├── policies/
│   ├── rbac/
│   └── resource-groups/
│
├── pipelines/
│   ├── azure-pipelines.yml
│   └── ai-finops-pipeline.yml
│
├── scripts/
│   ├── input/
│   ├── output/
│   └── ai-finops-advisor.py
│
└── README.md
```

## 🌐 Networking

The networking module implements a **Hub-Spoke topology** using Azure Virtual Network peering.

### Hub VNet

```text
Name:           vnet-hub
Address Space:  10.0.0.0/16
Resource Group: rg-network-hub
```

### Development Spoke

```text
Name:           vnet-dev-spoke
Address Space:  10.1.0.0/16
Resource Group: rg-network-dev
```

### VNet Peering

Bidirectional peering connects the Hub and Development Spoke:

```text
              vnet-hub
            10.0.0.0/16
                 │
          Hub ↔ Dev Peering
                 │
                 ▼
          vnet-dev-spoke
            10.1.0.0/16
```

The modular design provides a foundation for extending the platform with additional spokes and networking services.

## 🔐 Azure Governance

The platform implements **custom Azure Policy definitions and assignments at Management Group scope**.

### CostCenter Tag Enforcement

A custom policy requires the `CostCenter` tag to exist on resources.

```text
Resource Creation
       │
       ▼
CostCenter tag exists?
       │
     ┌─┴─┐
    Yes  No
     │    │
   Allow Deny
```

This supports consistent cost allocation and resource governance.

### Allowed Azure Regions

The platform restricts resources to the configured Azure regions:

* Central India
* South India

Resources deployed outside the permitted regions are denied by policy.

### Management Group Governance

```text
Management Group
       │
       ├── Require CostCenter Tag
       │
       └── Allowed Azure Regions
```

Centralizing these controls at Management Group scope allows governance policies to be applied consistently across the platform.

## 👤 Azure RBAC

The RBAC module supports reusable Management Group-level role assignments.

The current implementation assigns the **Reader** role to a specified principal at the target Management Group scope.

```text
Management Group
       │
       └── Reader
             │
          Principal
```

The target Management Group and principal are parameterized, allowing the module to be reused across different environments and scenarios.

## 📊 Monitoring

The monitoring module provisions a centralized **Azure Log Analytics Workspace**.

```text
Resource Group:
rg-monitoring

Workspace:
law-platform-monitoring

SKU:
PerGB2018

Retention:
30 days
```

This provides a centralized foundation for Azure platform observability and future integration with additional monitoring and diagnostic capabilities.

## 💰 FinOps

The platform includes a subscription-level Azure budget to establish proactive cost controls.

### Monthly Budget

```text
Budget Type:       Subscription
Amount:            $200
Frequency:         Monthly
Alert Threshold:   80%
Threshold Type:    Actual Spend
Operator:          GreaterThan
```

When actual spending exceeds the configured threshold, Azure sends a budget notification to the configured contact.

```text
Azure Consumption
       │
       ▼
Monthly Budget
       │
       ▼
80% Actual Spend
       │
       ▼
Budget Alert
       │
       ▼
Notification
```

This provides a basic FinOps guardrail that can be extended with additional budgets, anomaly detection, and automated optimization workflows.

## 🛡️ Resource Protection

The locks module implements an Azure Management Lock with:

```text
Lock Level: CanNotDelete
```

The lock is applied to a specified resource-group scope to prevent accidental deletion.

```text
Resource Group
       │
       ▼
CanNotDelete Lock
       │
       ▼
Protection from
Accidental Deletion
```

This provides an additional protection layer for important platform resources.

## 🤖 AI-Powered FinOps Advisor

The repository includes:

```text
scripts/ai-finops-advisor.py
```

The AI FinOps workflow processes Azure cost information and generates cost optimization insights.

```text
Azure Cost Data
      │
      ▼
   Input Data
      │
      ▼
AI FinOps Advisor
      │
      ▼
Cost Analysis
      │
      ▼
Optimization Insights
      │
      ▼
    Output
```

The workflow is integrated with Azure DevOps through:

```text
pipelines/ai-finops-pipeline.yml
```

This combines traditional FinOps controls with AI-assisted analysis.

## 🔄 CI/CD

Azure DevOps pipelines are included for automating platform workflows.

### Infrastructure Pipeline

```text
pipelines/azure-pipelines.yml
```

The infrastructure pipeline automates Terraform-based Dev and Prod deployments.

The pipeline includes:

* Terraform initialization
* Terraform planning
* Terraform deployment
* Azure service principal authentication
* Separate Dev and Prod stages
* Azure DevOps environments
* Secure pipeline variables

### AI FinOps Pipeline

```text
pipelines/ai-finops-pipeline.yml
```

Automates the AI-powered FinOps analysis workflow.

## 🌍 Environment Strategy

Infrastructure is organized into separate environment directories:

```text
environments/
├── dev/
└── prod/
```

This allows Development and Production configurations to be managed independently while sharing reusable Terraform modules.

The Dev environment currently integrates the FinOps module, while the shared Terraform module architecture allows additional platform capabilities to be introduced independently.

## 🧱 Terraform Module Design

The platform follows a modular Terraform architecture:

| Module            | Responsibility                               |
| ----------------- | -------------------------------------------- |
| `networking`      | Hub VNet, Dev Spoke VNet and VNet peering    |
| `policies`        | Management Group-level custom Azure Policies |
| `rbac`            | Management Group-level role assignments      |
| `monitoring`      | Log Analytics Workspace                      |
| `finops`          | Subscription budget and cost controls        |
| `locks`           | Resource deletion protection                 |
| `resource-groups` | Resource group provisioning                  |

This modular approach reduces duplication and allows individual platform capabilities to be reused across environments.

## 🏷️ Resource Tagging

The infrastructure uses standardized tags including:

```text
CostCenter  = IT
Environment = Dev / Shared
Owner       = Chaitanya
```

These tags provide a foundation for:

* Cost allocation
* Resource ownership
* Environment identification
* Governance
* Operational management

The `CostCenter` requirement is additionally enforced through Azure Policy.

## 🛠️ Technology Stack

* Microsoft Azure
* Terraform
* Azure DevOps
* Azure Policy
* Azure RBAC
* Azure Virtual Network
* VNet Peering
* Log Analytics
* Azure Cost Management
* FinOps
* Python
* AI / OpenAI
* PowerShell

## 🚀 Getting Started

### Prerequisites

* Azure subscription
* Azure CLI
* Terraform
* Git
* Azure DevOps access
* Appropriate Azure permissions

Authenticate with Azure:

```bash
az login
```

Select the required subscription:

```bash
az account set --subscription "<subscription-id>"
```

Navigate to the desired environment:

```bash
cd environments/dev
```

Initialize Terraform:

```bash
terraform init
```

Review the infrastructure changes:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply
```

> Always review the Terraform plan before applying changes to an Azure environment.

## 🔒 Platform Design Principles

### Infrastructure as Code

Azure infrastructure is defined and managed through Terraform.

### Modularity

Platform capabilities are separated into reusable Terraform modules.

### Environment Separation

Development and Production configurations are maintained independently.

### Centralized Governance

Azure Policy and RBAC are implemented at Management Group scope.

### Network Segmentation

The platform uses a Hub-Spoke network foundation with separate Hub and Development Spoke VNets.

### Automation

Azure DevOps pipelines automate infrastructure and FinOps workflows.

### Cost Awareness

Subscription-level budget controls provide proactive cost monitoring.

### Resource Protection

Management Locks help prevent accidental deletion of protected resources.

### AI-Assisted Optimization

Python-based AI analysis provides additional FinOps insights.

## 📈 Future Enhancements

Potential areas for extending the platform include:

* Additional Azure spoke networks
* Azure Firewall integration
* Private Endpoints and Private DNS
* Diagnostic Settings automation
* Azure Monitor alerts
* Terraform validation and security scanning
* Automated policy testing
* Infrastructure drift detection
* Azure Resource Graph integration
* Automated cost anomaly detection
* Additional AI-powered FinOps recommendations
* PowerShell-based operational automation

## 📚 Related Projects

### Enterprise Azure Landing Zone with DevOps & FinOps

[View Project](https://github.com/KrishnaChaitanyaVarma/Enterprise-Azure-Landing-Zone-with-DevOps-and-FinOps)

### Application Workload Infrastructure

[View Project](https://github.com/KrishnaChaitanyaVarma/app-workload-infrastructure)

## 👤 Author

**Krishna Chaitanya Varma**

Azure Infrastructure Engineer focused on Azure platform engineering, Infrastructure as Code, DevOps, cloud governance, FinOps, and automation.

[LinkedIn](https://www.linkedin.com/in/krish-p1/)
