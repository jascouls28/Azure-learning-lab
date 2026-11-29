Week 1 Day 2: Repo setup and assistant instructions

Date: 2026-11-28

1. Setup patch applied

Claim: The repo now has assistant instructions that both Copilot and Claude Code read, plus an incidents folder.

Command: git am with the setup patch on branch setup/roadmap, then a pull request.

Output: The commit added .github/copilot-instructions.md, CLAUDE.md and docs/incidents/.gitkeep. I removed ROADMAP.md from the commit (git rm --cached, .gitignore, git commit --amend) so my study plan stays local and out of the repo history.

What it proves: Instructions live in one file, and CLAUDE.md imports it with @.github/copilot-instructions.md, so both assistants follow the same rules.

2. Before the instructions were loaded

Claim: Without repo instructions, Copilot writes insecure, uncommented code.

Command: Copilot Chat (Ask mode): "Write a Bicep file for a storage account." The chat had started before the instructions file existed.

Output:

@description('Azure region')
param location string = resourceGroup().location

@description('Globally unique storage account name')
@minLength(3)
@maxLength(24)
param storageAccountName string

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
  }
}

output storageAccountId string = storageAccount.id
output blobEndpoint string = storageAccount.properties.primaryEndpoints.blob

What it proves: No comments, no SECURITY: labels, no allowSharedKeyAccess: false, no publicNetworkAccess, no network ACLs, no required tags. Copilot's default output doesn't meet my review checklist.

Fix: "Chat: Open Customizations → Instructions" showed the file was discovered. Starting a new chat fixed it, because chats don't reload instruction files partway through.

3. Reviewing Copilot's explanation of my storage module

Claim: Copilot's output is a first draft, and reviewing it found real errors.

Findings:

What Copilot said or did	Problem
Storage Account Contributor "cannot access blob/file data"	Wrong. It has listKeys and can write the account, so it can re-enable shared keys and read all the data. A control-plane role that can promote itself to data access.
Recommended Contributor to deploy the module	Too broad. It can manage almost every resource type in the group.
First "line by line" request	Gave a summary by section with no SECURITY: labels, so it ignored the format.
bypass: 'AzureServices'	Explained in circular terms with no risk named. It's the only exception to the network Deny rule.
Default tags (environment, managedBy)	Didn't notice they break my rule requiring owner, purpose, expires.
Missing settings	A line-by-line explanation can't show lines that aren't there, so publicNetworkAccess never came up. Explaining code isn't reviewing it.
4. Instructions changed based on those findings
Rule added or changed	Gap it closes
SECURITY: comments must name the specific risk	Circular bypass explanation
Finish explanations with a "Missing" list	Absent settings never coming up
Every resource needs owner, purpose, expires	Tag rule not checked
Say whether a role can read data indirectly or assign roles	The listKeys mistake
Explain files as a summary, then by block; line by line only for security lines	Too much noise to digest
Don't hardcode subscription or tenant IDs; resolve them at deploy time	The "never in files" rule was too blunt for cross-subscription work
5. After the changes

Command: New chat: "Explain modules/storage/storage-account.bicep"

Output:

text
I’ll trace the storage module and its key call sites, then summarize the template block by block.

Read 
Completed with input: {
  "path": "C:\\Users\\Owner\\Documents\\Projects\\azure-learning-lab\\modules\\storage\\storage-account.bicep"
}

Search for `storage-account\.bicep|module .*storage|Microsoft\.Storage/storageAccounts`

Read , lines 1 to 40
Completed with input: {
  "path": "C:\\Users\\Owner\\Documents\\Projects\\azure-learning-lab\\.github\\copilot-instructions.md",
  "view_range": [
    1,
    40
  ]
}

Read , lines 60 to 82
Completed with input: {
  "path": "C:\\Users\\Owner\\Documents\\Projects\\azure-learning-lab\\modules\\main.bicep",
  "view_range": [
    60,
    82
  ]
}

Search for `owner|purpose|expires`

## Summary

This `Bicep module` creates one Azure StorageV2 account with hardening settings. It defaults to locally redundant storage in the resource group’s region. Network access is denied by default, public blob access is disabled, and storage account keys are disabled. The module is invoked by `main.bicep`.

## Parameters

- `storageAccountName` — The globally unique account name. It must contain 3–24 lowercase letters or numbers.
- `location` — Deployment region; defaults to the resource group’s location.
- `skuName` — Storage redundancy:
  - `Standard_LRS`: lowest-cost local replication
  - `Standard_GRS`: geo-replication
  - `Standard_ZRS`: zone replication
- `kind` — Limits the account to `StorageV2` or `BlobStorage`. StorageV2 is the general-purpose default.
- `tags` — Governance and cost-tracking tags; defaults to `environment: dev` and `managedBy: bicep`.

The allowed SKU and kind decorators prevent unsupported values from being passed.

## Resource configuration

The `storage account resource` uses API version `2024-01-01`. It applies the supplied name, location, tags, SKU, and kind.

### Security-relevant settings

- `supportsHttpsTrafficOnly` prevents HTTP requests, reducing interception and credential theft risk.
- `minimumTlsVersion` rejects older, weaker TLS versions that attackers might exploit.
- `allowBlobPublicAccess` prevents anonymously downloadable data, reducing accidental exposure.
- `allowSharedKeyAccess` disables storage account keys. Applications must authenticate through Microsoft Entra ID and Azure RBAC.
- `networkAcls` blocks public network access unless Azure explicitly approves it. `bypass: AzureServices` permits trusted Microsoft Azure services to reach the account.

### Encryption

`Encryption` enables Microsoft-managed encryption for Blob and File services using `Microsoft.Storage`. This is encrypted at rest and included at no extra Microsoft-managed-key charge.

## Outputs

The module exposes:

- The full Azure resource ID
- The storage account name
- The primary blob endpoint

These can be consumed by later modules or deployment pipelines.

## Missing

- `owner`, `purpose`, and `expires` tags are required by repository policy, but this module currently only receives the caller’s generic `tags` object.
- No private endpoint is configured.
- No public-network IP allowlist or virtual-network rule is defined.
- No blob soft-delete, container soft-delete, versioning, or retention policy is configured.
- No diagnostic settings or log retention are configured.
- The module grants no Azure RBAC role. The caller or another module must grant the narrow Data role at this account’s scope; roles such as Blob Data Contributor permit data operations but not account administration.

What it proves: It gave a summary first, explained by block, and ended with a Missing list (tags, soft delete, diagnostics, private endpoint). Still imperfect: bypass still has no named risk, and publicNetworkAccess isn't on the Missing list. Week 2 Day 1 covers both.