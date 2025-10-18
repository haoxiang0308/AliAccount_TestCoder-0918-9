# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # This example uses the null provider for demonstration
    # In a real scenario, you would use cloud providers like aws, azure, gcp, etc.
  }
}

# Example virtual machine resource (using null_resource as placeholder)
# In a real scenario, this would be something like aws_instance, azurerm_virtual_machine, etc.
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource
  # In a real cloud environment, you would configure actual VM resources

  triggers = {
    # This ensures the resource is recreated if these values change
    vm_name = "example-vm"
    vm_size = "standard"
  }

  # Provisioning scripts would go here
  provisioner "local-exec" {
    command = "echo 'Virtual machine ${self.id} provisioned'"
  }
}

# Variables that might be used for VM configuration
variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "my-vm-instance"
}

variable "vm_size" {
  description = "Size/type of the virtual machine"
  type        = string
  default     = "standard"
}

# Output the VM details
output "vm_name" {
  value       = null_resource.virtual_machine.id
  description = "ID of the created virtual machine"
}