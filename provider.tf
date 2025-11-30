provider "azurerm" {
  features {
  }
  subscription_id = "2df30ff1-915d-4d35-974a-3d3155aaa413"
}
resource "azurerm_resource_group" "taki-rg1" {
  name     = "rg1-taki"
  location = "westus"
}


resource "azurerm_resource_group" "takirg3" {
  name     = "rg3-taki"
  location = "westeurope"
}

resource "azurerm_public_ip" "taki-rg1" {
  name                = "taki-ip1"
  resource_group_name = azurerm_resource_group.taki-rg1.name
  location            = azurerm_resource_group.taki-rg1.location
  allocation_method   = "Static"
}

resource "azurerm_virtual_network" "taki-rg1" {
  name                = "example-network"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.taki-rg1.location
  resource_group_name = azurerm_resource_group.taki-rg1.name
}

resource "azurerm_subnet" "taki-rg1" {
  name                 = "internal"
  resource_group_name  = azurerm_resource_group.taki-rg1.name
  virtual_network_name = azurerm_virtual_network.taki-rg1.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_network_interface" "taki-rg1" {
  name                = "taki-nic"
  location            = azurerm_resource_group.taki-rg1.location
  resource_group_name = azurerm_resource_group.taki-rg1.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.taki-rg1.id
    private_ip_address_allocation = "Dynamic"
  }
}

