#Requires -Version 7
#Requires -Modules @{ ModuleName = 'Az.Compute'; ModuleVersion = '11.7.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [string] $Location,

    [Parameter(Mandatory = $false)]
    [ValidateSet('VirtualMachine', 'DedicatedHost', 'Disk', 'AvailabilitySet')]
    [string] $ResourceType = 'VirtualMachine'
)

function New-VirtualMachineSkuEntry {
    [CmdletBinding()]
    param ()

    return [ordered] @{
        Name = $null
        Tier = $null
        Size = $null
        Family = $null
        #Kind = $null
        #Capacity = $null
        #Locations = $null
        #LocationInfo = $null
        Location = $null  # LocationInfo.Location
        Zones = $null  # LocationInfo.Zones
        #ApiVersions = $null
        #Costs = $null

        # Capabilities
        # - Basics
        'CpuArchitectureType' = $null
        'vCPUs' = $null
        'vCPUsAvailable' = $null
        'ParentSize' = $null
        'vCPUsConstraintsAllowed' = $null
        'vCPUsPerCore' = $null
        'MemoryGB' = $null
        # - Storage
        'DiskControllerTypes' = $null
        # - Local Storage
        'MaxResourceVolumeMB' = $null
        'CachedDiskBytes' = $null
        'CombinedTempDiskAndCachedIOPS' = $null
        'CombinedTempDiskAndCachedReadBytesPerSecond' = $null
        'CombinedTempDiskAndCachedWriteBytesPerSecond' = $null
        'NvmeDiskSizeInMiB' = $null
        'NvmeMaxReadBytesPerSecond' = $null
        'NvmeMaxReadIops' = $null
        'NvmeMaxWriteBytesPerSecond' = $null
        'NvmeMaxWriteIops' = $null
        'NvmeSizePerDiskInMiB' = $null
        # - Remote Storage
        'MaxDataDiskCount' = $null
        'PremiumIO' = $null
        'OSVhdSizeMB' = $null
        'EphemeralOSDiskSupported' = $null
        'SupportedEphemeralOSDiskPlacements' = $null
        'MaxWriteAcceleratorDisksAllowed' = $null
        'UncachedDiskIOPS' = $null
        'UncachedDiskBytesPerSecond' = $null
        # - Network
        'MaxNetworkInterfaces' = $null
        'AcceleratedNetworkingEnabled' = $null
        # - Accelerators
        'GPUs' = $null
        'RdmaEnabled' = $null
        # - Security
        'EncryptionAtHostSupported' = $null
        'TrustedLaunchDisabled' = $null
        'ConfidentialComputingType' = $null
        # - Features
        'HyperVGenerations' = $null
        'MemoryPreservingMaintenanceSupported' = $null
        'HibernationSupported' = $null
        # - Capacity
        'LowPriorityCapable' = $null
        'CapacityReservationSupported' = $null
        'SupportedCapacityReservationTypes' = $null
        # - Misc
        'RetirementDateUtc' = $null
        'ACUs' = $null
        'VMDeploymentTypes' = $null

        # Restrictions
        #Restrictions = $null
        #RestrictionInfo = $null
        'Restriction.Location' = $null  # Restrictions.RestrictionInfo.Locations
        'Restriction.Zone' = $null  # Restrictions.RestrictionInfo.Zones
    }
}

function New-DedicatedHostSkuEntry {
    [CmdletBinding()]
    param ()

    return [ordered] @{
        Name = $null
        # Tier = $null
        # Size = $null
        Family = $null
        #Kind = $null
        #Capacity = $null
        #Locations = $null
        #LocationInfo = $null
        Location = $null  # LocationInfo.Location
        Zones = $null
        #ApiVersions = $null
        #Costs = $null

        # Capabilities
        'vCPUs' = $null
        'Cores' = $null
        'vCPUsPerCore' = $null
        'SupportsAutoplacement' = $null

        # Restrictions
        #Restrictions = $null
        #RestrictionInfo = $null
        'Restriction.Location' = $null  # Restrictions.RestrictionInfo.Locations
        'Restriction.Zone' = $null  # Restrictions.RestrictionInfo.Zones
    }
}

function New-DiskSkuEntry {
    [CmdletBinding()]
    param ()

    return [ordered] @{
        Name = $null
        Tier = $null
        Size = $null
        # Family = $null
        # Kind = $null
        # Capacity = $null
        #Locations = $null
        #LocationInfo = $null
        Location = $null  # LocationInfo.Location
        Zones = $null
        #ApiVersions = $null
        #Costs = $null

        # Capabilities
        # - Basics
        'MinSizeGiB' = $null
        'MaxSizeGiB' = $null
        'MaxValueOfMaxShares' = $null
        'MinIOSizeKiBps' = $null
        'MaxIOSizeKiBps' = $null
        'PlatformFaultDomainCount' = $null
        'MaxZonalFaultDomainCount' = $null
        # - IOPS
        'MinIOps' = $null
        'MaxIOps' = $null
        'MaxIOpsPerformancePlus' = $null
        'MaxBurstIops' = $null
        'MinIopsReadOnly' = $null
        'MaxIopsReadOnly' = $null
        'MinIOpsReadWrite' = $null
        'MaxIOpsReadWrite' = $null
        'MinIopsPerGiBReadOnly' = $null
        'MaxIopsPerGiBReadOnly' = $null
        'MinIopsPerGiBReadWrite' = $null
        'MaxIopsPerGiBReadWrite' = $null
        # - Bandwidth
        'MinBandwidthMBps' = $null
        'MaxBandwidthMBps' = $null
        'MaxBandwidthMBpsPerformancePlus' = $null
        'MaxBurstBandwidthMBps' = $null
        'MinBandwidthMBpsReadOnly' = $null
        'MaxBandwidthMBpsReadOnly' = $null
        'MinBandwidthMBpsReadWrite' = $null
        'MaxBandwidthMBpsReadWrite' = $null
        # - Burst
        'MaxBurstDurationInMin' = $null
        'BurstCreditBucketSizeInIO' = $null
        'BurstCreditBucketSizeInGiB' = $null
        # - Billing
        'BillingPartitionSizes' = $null

        # Restrictions
        #Restrictions = $null
        #RestrictionInfo = $null
        'Restriction.Location' = $null  # Restrictions.RestrictionInfo.Locations
        'Restriction.Zone' = $null  # Restrictions.RestrictionInfo.Zones
    }
}

function New-AvailabilitySetSkuEntry {
    [CmdletBinding()]
    param ()

    # TODO:
    return [ordered] @{
    }
}

function Get-AzureVMSkuList {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string] $Location,

        [Parameter(Mandatory = $false)]
        [ValidateSet('VirtualMachine', 'DedicatedHost', 'Disk', 'AvailabilitySet')]
        [string] $ResourceType = 'VirtualMachine'
    )

    switch ($ResourceType){
        'VirtualMachine' {
            $filterResourceType = 'virtualMachines'
            $getSkuEntry = {
                param (
                    [Parameter(Mandatory = $true)]
                    [PSCustomObject] $Sku
                )

                $entry = New-VirtualMachineSkuEntry

                $entry.Name = $Sku.Name
                $entry.Tier = $Sku.Tier
                $entry.Size = $Sku.Size
                $entry.Family = $Sku.Family
                $entry.Location = $Sku.LocationInfo.Location
                $entry.Zones = $Sku.LocationInfo.Zones -join ', '

                # Capabilities
                $Sku.Capabilities | ForEach-Object -Process {
                    $capability = $_
                    if ($entry.Keys -notcontains $capability.Name) {
                        throw 'Unexpected capability: {0}' -f $capability.Name
                    }
                    $entry.$($capability.Name) = $capability.Value
                }
                
                # Restrictions
                if ($Sku.Restrictions.Count -ne 0) {
                    $Sku.Restrictions | ForEach-Object -Process {
                        $restriction = $_

                        $propertyName = 'Restriction.{0}' -f $restriction.Type
                        if ($entry.Keys -notcontains $propertyName) {
                            throw 'Unexpected restriction type: {0}' -f $restriction.Type
                        }

                        $locations = ($restriction.RestrictionInfo.Locations -join ',')
                        $zones = ($restriction.RestrictionInfo.Zones -join ',')
                        $reasonCode = $restriction.ReasonCode
                        $restrictionValue = if ($restriction.Type -eq 'Location') {
                            'Locations: {0}; ReasonCode: {1}' -f $locations, $reasonCode
                        }
                        elseif ($restriction.Type -eq 'Zone') {
                            'Locations: {0}; Zones: {1}; ReasonCode: {2}' -f $locations, $zones, $reasonCode
                        }
                        $entry.$($propertyName) = $restrictionValue
                    }
                }

                return [PSCustomObject] $entry
            }
        }
        'DedicatedHost' {
            $filterResourceType = 'hostGroups/hosts'
            $getSkuEntry = {
                param (
                    [Parameter(Mandatory = $true)]
                    [PSCustomObject] $Sku
                )

                $entry = New-DedicatedHostSkuEntry

                $entry.Name = $Sku.Name
                $entry.Family = $Sku.Family
                $entry.Location = $Sku.LocationInfo.Location
                $entry.Zones = $Sku.LocationInfo.Zones -join ', '

                # Capabilities
                $Sku.Capabilities | ForEach-Object -Process {
                    $capability = $_
                    if ($entry.Keys -notcontains $capability.Name) {
                        throw 'Unexpected capability: {0}' -f $capability.Name
                    }
                    $entry.$($capability.Name) = $capability.Value
                }

                # Restrictions
                if ($Sku.Restrictions.Count -ne 0) {
                    $Sku.Restrictions | ForEach-Object -Process {
                        $restriction = $_

                        $propertyName = 'Restriction.{0}' -f $restriction.Type
                        if ($entry.Keys -notcontains $propertyName) {
                            throw 'Unexpected restriction type: {0}' -f $restriction.Type
                        }

                        $locations = ($restriction.RestrictionInfo.Locations -join ',')
                        $zones = ($restriction.RestrictionInfo.Zones -join ',')
                        $reasonCode = $restriction.ReasonCode
                        $restrictionValue = if ($restriction.Type -eq 'Location') {
                            'Locations: {0}; ReasonCode: {1}' -f $locations, $reasonCode
                        }
                        elseif ($restriction.Type -eq 'Zone') {
                            'Locations: {0}; Zones: {1}; ReasonCode: {2}' -f $locations, $zones, $reasonCode
                        }
                        $entry.$($propertyName) = $restrictionValue
                    }
                }

                return [PSCustomObject] $entry
            }
        }
        'Disk' {
            $filterResourceType = 'disks'
            $getSkuEntry = {
                param (
                    [Parameter(Mandatory = $true)]
                    [PSCustomObject] $Sku
                )

                $entry = New-DiskSkuEntry

                $entry.Name = $Sku.Name
                $entry.Tier = $Sku.Tier
                $entry.Size = $Sku.Size
                $entry.Location = $Sku.LocationInfo.Location
                $entry.Zones = $Sku.LocationInfo.Zones -join ', '

                # Capabilities
                $Sku.Capabilities | ForEach-Object -Process {
                    $capability = $_
                    if ($entry.Keys -notcontains $capability.Name) {
                        throw 'Unexpected capability: {0}' -f $capability.Name
                    }
                    $entry.$($capability.Name) = $capability.Value
                }

                # Restrictions
                if ($Sku.Restrictions.Count -ne 0) {
                    $Sku.Restrictions | ForEach-Object -Process {
                        $restriction = $_

                        $propertyName = 'Restriction.{0}' -f $restriction.Type
                        if ($entry.Keys -notcontains $propertyName) {
                            throw 'Unexpected restriction type: {0}' -f $restriction.Type
                        }

                        $locations = ($restriction.RestrictionInfo.Locations -join ',')
                        $zones = ($restriction.RestrictionInfo.Zones -join ',')
                        $reasonCode = $restriction.ReasonCode
                        $restrictionValue = if ($restriction.Type -eq 'Location') {
                            'Locations: {0}; ReasonCode: {1}' -f $locations, $reasonCode
                        }
                        elseif ($restriction.Type -eq 'Zone') {
                            'Locations: {0}; Zones: {1}; ReasonCode: {2}' -f $locations, $zones, $reasonCode
                        }
                        $entry.$($propertyName) = $restrictionValue
                    }
                }

                return [PSCustomObject] $entry
            }
        }
        'AvailabilitySet' {
            $filterResourceType = 'availabilitySets'
            $getSkuEntry = {
                return New-AvailabilitySetSkuEntry
            }
        }
        default {
            throw 'Unexpected resource type: {0}' -f $ResourceType
        }
    }

    $skuList = Get-AzComputeResourceSku -Location $Location |
        Where-Object -Property 'ResourceType' -EQ -Value $filterResourceType |
        ForEach-Object -Process {
            $sku = $_
            $skuEntry = $getSkuEntry.Invoke($sku)

            # Capabilities
            # $sku.Capabilities | ForEach-Object -Process {
            #     $capability = $_
            #     if ($skuEntry.PSObject.Properties.Name -notcontains $capability.Name) {
            #         throw 'Unexpected capability: {0}' -f $capability.Name
            #     }
            #     $entry.$($capability.Name) = $capability.Value
            # }

            # # Restrictions
            # if ($sku.Restrictions.Count -ne 0) {
            #     $sku.Restrictions | ForEach-Object -Process {
            #         $restriction = $_

            #         $propertyName = 'Restriction.{0}' -f $restriction.Type
            #         if ($skuEntry.PSObject.Properties.Name -notcontains $propertyName) {
            #             throw 'Unexpected restriction type: {0}' -f $restriction.Type
            #         }

            #         $locations = ($restriction.RestrictionInfo.Locations -join ',')
            #         $zones = ($restriction.RestrictionInfo.Zones -join ',')
            #         $reasonCode = $restriction.ReasonCode
            #         $restrictionValue = if ($restriction.Type -eq 'Location') {
            #             'Locations: {0}; ReasonCode: {1}' -f $locations, $reasonCode
            #         }
            #         elseif ($restriction.Type -eq 'Zone') {
            #             'Locations: {0}; Zones: {1}; ReasonCode: {2}' -f $locations, $zones, $reasonCode
            #         }
            #         $skuEntry.$($propertyName) = $restrictionValue
            #     }
            # }

            $skuEntry
        }
    
    return $skuList
}

function Get-AzureVMPriceList {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string] $Location
    )

    $filters = @(
        ('armRegionName eq ''{0}''' -f $Location),
        'type eq ''Consumption''',
        'contains(productName, ''Virtual Machines'')',
        'contains(productName, ''Windows'')'
    )
    $baseUri = 'https://prices.azure.com/api/retail/prices'

    $uri = $baseUri + '?$filter=' + ($filters -join ' and ')
    $priceList = @()
    while ($true)
    {
        $params = @{
            Uri         = $uri
            Method      = [Microsoft.PowerShell.Commands.WebRequestMethod]::Get
            ContentType = 'application/json;charset=utf-8'
        }
        $result = Invoke-RestMethod @params

        $priceList += $result.Items

        if ($result.NextPageLink -eq $null) { break }
        $uri = $result.NextPageLink
    }

    return $priceList
}

if ($ResourceType -eq 'VirtualMachine') {
    $vmPriceLookup = @{}
    Get-AzureVMPriceList -Location $Location | ForEach-Object -Process {
        $vmPriceLookup[$_.armSkuName] = $_
    }
}

Get-AzureVMSkuList -Location $Location -ResourceType $ResourceType | ForEach-Object -Process {
    $vmSku = $_

    $result = [ordered] @{}
    foreach ($name in $vmSku.PSObject.Properties.Name) {
        $result[$name] = $vmSku.$name
    }

    if ($ResourceType -eq 'VirtualMachine') {
        $vmPrice = $vmPriceLookup[$vmSku.Name]
        $result['retailPrice'] = $vmPrice.retailPrice
        $result['unitPrice'] = $vmPrice.unitPrice
        $result['unitOfMeasure'] = $vmPrice.unitOfMeasure
        $result['currencyCode'] = $vmPrice.currencyCode
    }

    [PSCustomObject] $result
}
