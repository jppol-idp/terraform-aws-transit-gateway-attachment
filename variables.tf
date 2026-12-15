variable "dns_support" {
  description = "Whether DNS support is `enabled`. Valid values: `disable`, `enable`. Default value: `enable`."
  type        = string
  default     = "enable"
}

variable "tgw-id" {
  description = "ID of tgw"
  type        = string
}

variable "subnet-tag-filter-key" {
  description = "Key of the tag to filter subnets. Default value: `Name`."
  type        = string
  default     = "Name"
}

variable "subnet-tag-filter-value" {
  description = "Value of the tag to filter subnets. Default value: `*Private*`."
  type        = string
  default     = "*Private*"
}

variable "vpc-tag-filter-key" {
  description = "Key of the tag to filter vpcs. Default value: `Name`."
  type        = string
  default     = "Name"
}

variable "vpc-tag-filter-value" {
  description = "Value of the tag to filter subnets. Default value: `*Private*`."
  type        = string
}

variable "tgw-attachment-name" {
  description = "Name of the tgw attachment. Default value: `None`."
  type        = string
  default     = ""
}

variable "tgw-routed-subnets" {
  description = "List of subnets to route to tgw. Default value: ['10.0.0.0/8', '172.16.0.0/12']."
  type        = list(string)
  default     = ["10.0.0.0/8", "172.16.0.0/12"]
}

variable "tgw-appliance-mode-support" {
  description = "Whether the tgw attachment supports appliance mode. Default value: `false`."
  type        = bool
  default     = false
}

variable "route-subnet-tag-filter-values" {
  description = "Values of `subnet-tag-filter-key` whose subnets' route tables get the TGW routes, independent of where the VPC is attached. Default value: null, which routes the subnets the VPC is attached in (`subnet-tag-filter-value`)."
  type        = list(string)
  default     = null
}
