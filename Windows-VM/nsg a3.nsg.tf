resource "azurerm_network_security_group" "example" {
  name                = "${var.subnet_name}-${local.resource_name_prefix}-nsg"
  location            = azurerm_resource_group.my_rg.location
  resource_group_name = azurerm_resource_group.my_rg.name
  tags                = local.project_tags
}
resource "azurerm_subnet_network_security_group_association" "nsg_association" {
  subnet_id                 = azurerm_subnet.web_subnet.id
  network_security_group_id = azurerm_network_security_group.example.id

}