# azure-vm-sku-helper-script

## Virtual machines

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType VirtualMachine | Out-GridView
```

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType VirtualMachine | ConvertTo-Csv -NoTypeInformation -Delimiter "`t" | Set-Clipboard
```

## Dedicated hosts

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType DedicatedHost | Out-GridView
```

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType DedicatedHost | ConvertTo-Csv -NoTypeInformation -Delimiter "`t" | Set-Clipboard
```

## Disks

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType Disk | Out-GridView
```

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType Disk | ConvertTo-Csv -NoTypeInformation -Delimiter "`t" | Set-Clipboard
```

## Availability sets

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType AvailabilitySet | Out-GridView
```

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast -ResourceType AvailabilitySet | ConvertTo-Csv -NoTypeInformation -Delimiter "`t" | Set-Clipboard
```

## License

Copyright (c) 2024-present Takeshi Katano. All rights reserved. This software is released under the [MIT License](https://github.com/tksh164/azure-vm-sku-helper-script/blob/main/LICENSE).

Disclaimer: The codes stored herein are my own personal codes and do not related my employer's any way.
