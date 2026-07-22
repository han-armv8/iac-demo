# DynamoDB Terraform configuration

A small Terraform root module that creates an encrypted, on-demand DynamoDB table. It is ready to run from a Scalr workspace.

## Scalr setup

1. Connect this repository to a Scalr VCS workspace.
2. Set the workspace working directory to `terraform`.
3. Attach a Scalr AWS provider configuration/assume-role integration with permission to manage DynamoDB tables. Do not commit AWS credentials.
4. Optionally add Terraform variables in Scalr, such as:

   | Variable | Example |
   | --- | --- |
   | `aws_region` | `eu-west-1` |
   | `table_name` | `my-app-data` |
   | `partition_key` | `id` |
   | `tags` | `{"Environment":"dev","Owner":"platform"}` (HCL) |

5. Queue a plan and apply it in Scalr.

No backend is declared here because Scalr configures and manages remote state for the workspace.

## Local use

```shell
cd terraform
terraform init
terraform plan -var='table_name=my-app-data'
terraform apply -var='table_name=my-app-data'
```

Local runs require AWS credentials in the standard AWS environment variables or credentials files.

## Inputs

| Name | Description | Default |
| --- | --- | --- |
| `aws_region` | AWS region for the table | `eu-west-1` |
| `table_name` | DynamoDB table name | `scalr-demo` |
| `partition_key` | Partition key name | `id` |
| `partition_key_type` | Partition key type (`S`, `N`, or `B`) | `S` |
| `point_in_time_recovery_enabled` | Enable point-in-time recovery | `true` |
| `deletion_protection_enabled` | Prevent table deletion | `false` |
| `tags` | Additional tags | `{}` |

## Outputs

- `table_name`
- `table_arn`
- `table_id`
