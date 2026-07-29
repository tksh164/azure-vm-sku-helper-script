# azure-vm-sku-helper-script

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast | Out-GridView
```

```powershell
PS > .\Get-AzureVMSizeCapabilities.ps1 -Location japaneast | ConvertTo-Csv -NoTypeInformation -Delimiter "`t" | Set-Clipboard
```
