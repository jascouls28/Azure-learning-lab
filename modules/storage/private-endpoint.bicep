// Private connectivity for the Storage account's Blob service

// ============================================================
// PARAMETERS
// ============================================================

@description('Name of the private endpoint')
param privateEndpointName string

@description('Name of the Storage account')
param storageAccountName string

@description('Resource ID of the Storage account')
param storageAccountId string

@description('Resource ID of the private endpoint subnet')
param subnetId string

@description('Resource ID of the virtual network')
param virtualNetworkId string

@description('Azure region for the private endpoint')
param location string

@description('Tags for resource governance and cost tracking')
param tags object = {
  environment: 'dev'
  managedBy: 'bicep'
}

var privateDnsZoneName = 'privatelink.blob.${environment().suffixes.storage}'

// ============================================================
// RESOURCES
// ============================================================

resource privateDnsZone 'Microsoft.Network/privateDnsZones@2020-06-01' = {
  name: privateDnsZoneName
  location: 'global'
  tags: tags
}

resource privateDnsVnetLink 'Microsoft.Network/privateDnsZones/virtualNetworkLinks@2020-06-01' = {
  parent: privateDnsZone
  name: '${storageAccountName}-vnet-link'
  location: 'global'
  properties: {
    registrationEnabled: false
    virtualNetwork: {
      id: virtualNetworkId
    }
  }
}

resource privateEndpoint 'Microsoft.Network/privateEndpoints@2024-05-01' = {
  name: privateEndpointName
  location: location
  tags: tags
  properties: {
    subnet: {
      id: subnetId
    }
    privateLinkServiceConnections: [
      {
        name: '${storageAccountName}-blob'
        properties: {
          privateLinkServiceId: storageAccountId
          groupIds: [
            'blob'
          ]
        }
      }
    ]
  }
}

resource privateDnsZoneGroup 'Microsoft.Network/privateEndpoints/privateDnsZoneGroups@2024-05-01' = {
  parent: privateEndpoint
  name: 'default'
  properties: {
    privateDnsZoneConfigs: [
      {
        name: 'blob'
        properties: {
          privateDnsZoneId: privateDnsZone.id
        }
      }
    ]
  }
}

// ============================================================
// OUTPUTS
// ============================================================

@description('Resource ID of the Blob private endpoint')
output privateEndpointId string = privateEndpoint.id
