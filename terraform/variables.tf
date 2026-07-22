variable "aws_region" {
  description = "AWS region in which to create the DynamoDB table."
  type        = string
  default     = "eu-west-1"
}

variable "table_name" {
  description = "Name of the DynamoDB table."
  type        = string
  default     = "scalr-demo"

  validation {
    condition     = length(var.table_name) >= 3 && length(var.table_name) <= 255
    error_message = "table_name must contain between 3 and 255 characters."
  }
}

variable "partition_key" {
  description = "Name of the table partition key."
  type        = string
  default     = "id"
}

variable "partition_key_type" {
  description = "DynamoDB type of the partition key: S (string), N (number), or B (binary)."
  type        = string
  default     = "S"

  validation {
    condition     = contains(["S", "N", "B"], var.partition_key_type)
    error_message = "partition_key_type must be S, N, or B."
  }
}

variable "point_in_time_recovery_enabled" {
  description = "Whether to enable point-in-time recovery."
  type        = bool
  default     = true
}

variable "deletion_protection_enabled" {
  description = "Whether to prevent accidental deletion of the table."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional tags to apply to the DynamoDB table."
  type        = map(string)
  default     = {}
}
