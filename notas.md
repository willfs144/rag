wisuarez@PCJ0LGEMQ MINGW64 /e/William/SUBTICS/rag
$ bash deploy.sh
Registrando proveedores necesarios...
{
  "id": "/subscriptions/2b2dc899-80f5-4ac1-a86b-6c7df6a20a5b/resourceGroups/rg-rag-williamfgn",
  "location": "eastus2",
  "managedBy": null,
  "name": "rg-rag-williamfgn",
  "properties": {
    "provisioningState": "Succeeded"
  },
  "tags": null,
  "type": "Microsoft.Resources/resourceGroups"
}
Azure OpenAI soft-deleted detectado. Restaurando: openai-rag-williamfgn
{
  "etag": "\"e100594b-0000-0200-0000-6a07a1d40000\"",
  "id": "/subscriptions/2b2dc899-80f5-4ac1-a86b-6c7df6a20a5b/resourceGroups/rg-rag-williamfgn/providers/Microsoft.CognitiveServices/accounts/openai-rag-williamfgn",
  "identity": null,
  "kind": "OpenAI",
  "location": "eastus2",
  "name": "openai-rag-williamfgn",
  "properties": {
    "abusePenalty": null,
    "allowProjectManagement": false,
    "allowedFqdnList": null,
    "amlWorkspace": null,
    "apiProperties": {
      "aadClientId": null,
      "aadTenantId": null,
      "eventHubConnectionString": null,
      "qnaAzureSearchEndpointId": null,
      "qnaAzureSearchEndpointKey": null,
      "qnaRuntimeEndpoint": null,
      "statisticsEnabled": null,
      "storageAccountConnectionString": null,
      "superUser": null,
      "websiteName": null
    },
    "associatedProjects": null,
    "callRateLimit": {
      "count": null,
      "renewalPeriod": null,
      "rules": [
        {
          "count": 30.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.dalle.post",
          "matchPatterns": [
            {
              "method": "POST",
              "path": "dalle/*"
            },
            {
              "method": "POST",
              "path": "openai/images/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 1.0
        },
        {
          "count": 30.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.dalle.other",
          "matchPatterns": [
            {
              "method": "*",
              "path": "dalle/*"
            },
            {
              "method": "*",
              "path": "openai/operations/images/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 1.0
        },
        {
          "count": 120.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.assistants.list",
          "matchPatterns": [
            {
              "method": "GET",
              "path": "openai/assistants"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 120.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.threads.list",
          "matchPatterns": [
            {
              "method": "GET",
              "path": "openai/threads"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 120.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.vectorstores.list",
          "matchPatterns": [
            {
              "method": "GET",
              "path": "openai/vector_stores"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 60.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.vectorstores.post",
          "matchPatterns": [
            {
              "method": "POST",
              "path": "openai/vector_stores"
            },
            {
              "method": "POST",
              "path": "openai/vector_stores/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 1.0
        },
        {
          "count": 6000.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.assistants.default",
          "matchPatterns": [
            {
              "method": "*",
              "path": "openai/assistants"
            },
            {
              "method": "*",
              "path": "openai/assistants/*"
            },
            {
              "method": "*",
              "path": "openai/threads"
            },
            {
              "method": "*",
              "path": "openai/threads/*"
            },
            {
              "method": "*",
              "path": "openai/vector_stores"
            },
            {
              "method": "*",
              "path": "openai/vector_stores/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 100000.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.responses.default",
          "matchPatterns": [
            {
              "method": "*",
              "path": "openai/responses"
            },
            {
              "method": "*",
              "path": "openai/responses/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 1.0
        },
        {
          "count": 30.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.batches.post",
          "matchPatterns": [
            {
              "method": "POST",
              "path": "openai/v1/batches"
            },
            {
              "method": "POST",
              "path": "openai/batches"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 500.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.batches.get",
          "matchPatterns": [
            {
              "method": "GET",
              "path": "openai/v1/batches/*"
            },
            {
              "method": "GET",
              "path": "openai/batches/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 100.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.batches.list",
          "matchPatterns": [
            {
              "method": "GET",
              "path": "openai/v1/batches"
            },
            {
              "method": "GET",
              "path": "openai/batches"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 120.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai.moderations.post",
          "matchPatterns": [
            {
              "method": "POST",
              "path": "openai/v1/moderations"
            },
            {
              "method": "POST",
              "path": "openai/v1/moderations/exp/safeberry"
            },
            {
              "method": "POST",
              "path": "openai/v1/safeberry/moderations"
            }
          ],
          "minCount": null,
          "renewalPeriod": 60.0
        },
        {
          "count": 30.0,
          "dynamicThrottlingEnabled": null,
          "key": "openai",
          "matchPatterns": [
            {
              "method": "*",
              "path": "openai/*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 1.0
        },
        {
          "count": 30.0,
          "dynamicThrottlingEnabled": null,
          "key": "default",
          "matchPatterns": [
            {
              "method": "*",
              "path": "*"
            }
          ],
          "minCount": null,
          "renewalPeriod": 1.0
        }
      ]
    },
    "capabilities": [
      {
        "name": "VirtualNetworks",
        "value": null
      },
      {
        "name": "CustomerManagedKey",
        "value": null
      },
      {
        "name": "EnabledApimVnet",
        "value": "true"
      },
      {
        "name": "useEndpointRateLimiter",
        "value": "Enabled"
      },
      {
        "name": "MaxFineTuneCount",
        "value": "500"
      },
      {
        "name": "MaxRunningFineTuneCount",
        "value": "1"
      },
      {
        "name": "MaxUserFileCount",
        "value": "100"
      },
      {
        "name": "MaxTrainingFileSize",
        "value": "512000000"
      },
      {
        "name": "MaxUserFileImportDurationInHours",
        "value": "1"
      },
      {
        "name": "MaxFineTuneJobDurationInHours",
        "value": "720"
      },
      {
        "name": "MaxEvaluationRunDurationInHours",
        "value": "5"
      },
      {
        "name": "MaxRunningEvaluationCount",
        "value": "5"
      },
      {
        "name": "MaxRunningGlobalStandardFineTuneCount",
        "value": "3"
      },
      {
        "name": "TrustedServices",
        "value": "Microsoft.CognitiveServices,Microsoft.MachineLearningServices,Microsoft.Search,Microsoft.VideoIndexer"
      },
      {
        "name": "NetworkSecurityPerimeter",
        "value": null
      },
      {
        "name": "RaiMonitor",
        "value": null
      },
      {
        "name": "quotaRefundsEnabled",
        "value": "false"
      }
    ],
    "commitmentPlanAssociations": null,
    "customSubDomainName": null,
    "dateCreated": "2026-05-15T21:24:50.9331232Z",
    "defaultProject": null,
    "deletionDate": null,
    "disableLocalAuth": null,
    "dynamicThrottlingEnabled": null,
    "encryption": null,
    "endpoint": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
    "endpoints": {
      "Azure OpenAI Legacy API - Latest moniker": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Dall-E API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Language Model Instance API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Model Scaleset API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Moderations API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Realtime API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Response API on Websocket": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Sora API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "OpenAI Whisper API": "https://openai-rag-williamfgn-d3918.openai.azure.com/",
      "Token Service API": "https://openai-rag-williamfgn-d3918.openai.azure.com/"
    },
    "foundryAutoUpgrade": null,
    "internalId": "d39181469d9544e592b2c7d49dd56d66",
    "isMigrated": false,
    "locations": null,
    "migrationToken": null,
    "networkAcls": null,
    "networkInjections": null,
    "privateEndpointConnections": [],
    "provisioningState": "Succeeded",
    "publicNetworkAccess": "Enabled",
    "quotaLimit": null,
    "raiMonitorConfig": null,
    "restore": null,
    "restrictOutboundNetworkAccess": null,
    "scheduledPurgeDate": null,
    "skuChangeInfo": null,
    "storedCompletionsDisabled": null,
    "userOwnedStorage": null
  },
  "resourceGroup": "rg-rag-williamfgn",
  "sku": {
    "capacity": null,
    "family": null,
    "name": "S0",
    "size": null,
    "tier": null
  },
  "systemData": {
    "createdAt": "2026-05-15T22:44:02.131941+00:00",
    "createdBy": "wfsuarezb@udistrital.edu.co",
    "createdByType": "User",
    "lastModifiedAt": "2026-05-15T22:44:02.131941+00:00",
    "lastModifiedBy": "wfsuarezb@udistrital.edu.co",
    "lastModifiedByType": "User"
  },
  "tags": null,
  "type": "Microsoft.CognitiveServices/accounts"
}
Deployment existente detectado: gpt-4o
{
  "accessTier": "Hot",
  "accountMigrationInProgress": null,
  "allowBlobPublicAccess": false,
  "allowCrossTenantReplication": false,
  "allowSharedKeyAccess": null,
  "allowedCopyScope": null,
  "azureFilesIdentityBasedAuthentication": null,
  "blobRestoreStatus": null,
  "creationTime": "2026-05-15T22:45:44.085997+00:00",
  "customDomain": null,
  "defaultToOAuthAuthentication": null,
  "dnsEndpointType": null,
  "dualStackEndpointPreference": null,
  "enableExtendedGroups": null,
  "enableHttpsTrafficOnly": true,
  "enableNfsV3": null,
  "encryption": {
    "encryptionIdentity": null,
    "keySource": "Microsoft.Storage",
    "keyVaultProperties": null,
    "requireInfrastructureEncryption": null,
    "services": {
      "blob": {
        "enabled": true,
        "keyType": "Account",
        "lastEnabledTime": "2026-05-15T22:45:44.463514+00:00"
      },
      "file": {
        "enabled": true,
        "keyType": "Account",
        "lastEnabledTime": "2026-05-15T22:45:44.463514+00:00"
      },
      "queue": null,
      "table": null
    }
  },
  "extendedLocation": null,
  "failoverInProgress": null,
  "geoPriorityReplicationStatus": null,
  "geoReplicationStats": null,
  "id": "/subscriptions/2b2dc899-80f5-4ac1-a86b-6c7df6a20a5b/resourceGroups/rg-rag-williamfgn/providers/Microsoft.Storage/storageAccounts/storagerragwilliam14571",
  "identity": null,
  "immutableStorageWithVersioning": null,
  "isHnsEnabled": null,
  "isLocalUserEnabled": null,
  "isSftpEnabled": null,
  "isSkuConversionBlocked": null,
  "keyCreationTime": {
    "key1": "2026-05-15T22:45:44.463514+00:00",
    "key2": "2026-05-15T22:45:44.463514+00:00"
  },
  "keyPolicy": null,
  "kind": "StorageV2",
  "largeFileSharesState": null,
  "lastGeoFailoverTime": null,
  "location": "eastus2",
  "minimumTlsVersion": "TLS1_0",
  "name": "storagerragwilliam14571",
  "networkRuleSet": {
    "bypass": "AzureServices",
    "defaultAction": "Allow",
    "ipRules": [],
    "ipv6Rules": [],
    "resourceAccessRules": null,
    "virtualNetworkRules": []
  },
  "placement": null,
  "primaryEndpoints": {
    "blob": "https://storagerragwilliam14571.blob.core.windows.net/",
    "dfs": "https://storagerragwilliam14571.dfs.core.windows.net/",
    "file": "https://storagerragwilliam14571.file.core.windows.net/",
    "internetEndpoints": null,
    "ipv6Endpoints": null,
    "microsoftEndpoints": null,
    "queue": "https://storagerragwilliam14571.queue.core.windows.net/",
    "table": "https://storagerragwilliam14571.table.core.windows.net/",
    "web": "https://storagerragwilliam14571.z20.web.core.windows.net/"
  },
  "primaryLocation": "eastus2",
  "privateEndpointConnections": [],
  "provisioningState": "Succeeded",
  "publicNetworkAccess": null,
  "resourceGroup": "rg-rag-williamfgn",
  "routingPreference": null,
  "sasPolicy": null,
  "secondaryEndpoints": null,
  "secondaryLocation": null,
  "sku": {
    "name": "Standard_LRS",
    "tier": "Standard"
  },
  "statusOfPrimary": "available",
  "statusOfSecondary": null,
  "storageAccountSkuConversionStatus": null,
  "tags": {},
  "type": "Microsoft.Storage/storageAccounts",
  "zones": null
}
🔑 Azure Storage Key:
[
  {
    "creationTime": "2026-05-15T22:45:44.463514+00:00",
    "keyName": "key1",
    "permissions": "FULL",
    "value": "<REDACTED>"
  },
  {
    "creationTime": "2026-05-15T22:45:44.463514+00:00",
    "keyName": "key2",
    "permissions": "FULL",
    "value": "<REDACTED>"
  }
]
🌐 Azure Storage Endpoint:
{
  "blob": "https://storagerragwilliam14571.blob.core.windows.net/",
  "dfs": "https://storagerragwilliam14571.dfs.core.windows.net/",
  "file": "https://storagerragwilliam14571.file.core.windows.net/",
  "internetEndpoints": null,
  "ipv6Endpoints": null,
  "microsoftEndpoints": null,
  "queue": "https://storagerragwilliam14571.queue.core.windows.net/",
  "table": "https://storagerragwilliam14571.table.core.windows.net/",
  "web": "https://storagerragwilliam14571.z20.web.core.windows.net/"
}
{
  "authOptions": {
    "apiKeyOnly": {}
  },
  "computeType": "Default",
  "dataExfiltrationProtections": [],
  "disableLocalAuth": false,
  "encryptionWithCmk": {
    "encryptionComplianceStatus": "Compliant",
    "enforcement": "Unspecified"
  },
  "endpoint": "https://search-rag-williamfgn.search.windows.net",
  "hostingMode": "default",
  "id": "/subscriptions/2b2dc899-80f5-4ac1-a86b-6c7df6a20a5b/resourceGroups/rg-rag-williamfgn/providers/Microsoft.Search/searchServices/search-rag-williamfgn",
  "location": "East US",
  "name": "search-rag-williamfgn",
  "networkRuleSet": {
    "bypass": "None",
    "ipRules": []
  },
  "partitionCount": 1,
  "privateEndpointConnections": [],
  "provisioningState": "succeeded",
  "publicNetworkAccess": "Enabled",
  "replicaCount": 1,
  "resourceGroup": "rg-rag-williamfgn",
  "semanticSearch": "free",
  "sharedPrivateLinkResources": [],
  "sku": {
    "name": "basic"
  },
  "status": "running",
  "statusDetails": "",
  "systemData": {
    "createdAt": "2026-05-15T22:46:21.188Z"
  },
  "tags": {},
  "type": "Microsoft.Search/searchServices",
  "upgradeAvailable": "notAvailable"
}
🔑 Azure OpenAI Key:
{
  "key1": "<REDACTED>",
  "key2": "<REDACTED>"
}
🔑 Azure AI Search Key:
{
  "primaryKey": "<REDACTED>",
  "secondaryKey": "<REDACTED>"
}
✅ ¡Entorno RAG listo para usar!

wisuarez@PCJ0LGEMQ MINGW64 /e/William/SUBTICS/rag