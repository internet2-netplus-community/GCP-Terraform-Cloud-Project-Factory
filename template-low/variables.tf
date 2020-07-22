/**
 * Copyright 2018 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

variable "project_name" {
  description = "project name"
  default = "variable"
}

variable "folder_id" {
  description = "folder for project"
  default = ######
}

variable "organization_id" {
  description = "The organization id for the associated services"
  default = "######"
}

variable "billing_account" {
  description = "The ID of the billing account to associate this project with"
  default = "######-######-######"
}

variable "credentials_path" {
  description = "Path to a service account credentials file with rights to run the Project Factory. If this file is absent Terraform will fall back to Application Default Credentials."
  default     = "/home/gcp-provisioning/secrets/credentials.json"
}

variable "default_service_account" {
  description = "Project default service account setting: can be one of `delete`, `deprivilege`, `disable`, or `keep`."
  default     = "deprivilege"
}

variable "group_name" {
  description = "Project Owner group"
}

 variable "budget_amount" {
   description = "budget amount for alerting"
}

 variable "billing_labels" {
   description = "Billing numbers for bill back"
}
