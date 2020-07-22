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
data "terraform_remote_state" "tfstate-gcp" {
  backend = "gcs"
  config = {
     bucket = "###yourbucketnamehere####"
     prefix = "lowrisk_${var.project_name}"
     }
}

locals {
  credentials_file_path = var.credentials_path
}

/******************************************
  Provider configuration
 *****************************************/
provider "google" {
  credentials = file(local.credentials_file_path)
  version     = "~> 3.6.0"
  region      = "us-central1"
}

provider "google-beta" {
  credentials = file(local.credentials_file_path)
  version     = "~> 3.6.0"
  region      = "us-central1"
}

provider "null" {
  version = "~> 2.1"
}

provider "random" {
  version = "~> 2.2"
}

module "project-factory" {
  source                  = "github.com/terraform-google-modules/terraform-google-project-factory?ref=v8.0.1"
  random_project_id       = true
  name                    = var.project_name
  org_id                  = var.organization_id
  billing_account         = var.billing_account
  credentials_path        = local.credentials_file_path
  default_service_account = var.default_service_account
  folder_id		  = var.folder_id
  budget_amount		  = var.budget_amount
  labels                  = var.billing_labels
}

resource "google_compute_firewall" "default" {
  name    = "default-firewall-${var.project_name}"
  network = google_compute_network.default.name
  project = module.project-factory.project_id

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["22", "3389"]
	}
    source_ranges = ["yourcampussubnethere/16", "198.51.254.0/24","35.235.240.0/20"]

}

resource "google_compute_network" "default" {
  name = "default-${var.project_name}"
  description = "Default Network"
  project = module.project-factory.project_id
}

 resource "google_project_iam_member" "project"  {
  project = module.project-factory.project_id
  role = "roles/editor"
  member  = var.group_name
}

