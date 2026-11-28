using '../modules/main.bicep'

param baseName = 'azlearnwus2lab739'
param location = 'westus2'
param environment = 'dev'
param vmAdminUsername = 'azureuser'
param vmSshPublicKey = 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBjNA+0pEwtX0BDe5VycLQi/Ciakxhguw4jqzjkhFnoJ azure-learning-lab'
param vnetAddressPrefix = '10.0.0.0/16'
param subnets = [
  {
    name: 'snet-app'
    addressPrefix: '10.0.1.0/24'
  }
  {
    name: 'snet-data'
    addressPrefix: '10.0.2.0/24'
  }
]
