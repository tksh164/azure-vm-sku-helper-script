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
        'SupportedProcessorModes' = $null
        'DefaultProcessorMode' = $null
        'SupportedVirtualizationTypes' = $null

        # Restrictions
        #Restrictions = $null
        #RestrictionInfo = $null
        'Restriction.Location' = $null  # Restrictions.RestrictionInfo.Locations
        'Restriction.Zone' = $null  # Restrictions.RestrictionInfo.Zones

        # Pricing
        'RetailPrice' = $null
        'UnitPrice' = $null
        'UnitOfMeasure' = $null
        'CurrencyCode' = $null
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

        'RetirementDateUtc' = $null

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

    return [ordered] @{
        Name = $null
        #Tier = $null
        #Size = $null
        # Family = $null
        # Kind = $null
        # Capacity = $null
        #Locations = $null
        #LocationInfo = $null
        Location = $null  # LocationInfo.Location
        #Zones = $null
        #ApiVersions = $null
        #Costs = $null

        # Capabilities
        'MaximumPlatformFaultDomainCount' = $null

        # Restrictions
        #Restrictions = $null
        #RestrictionInfo = $null
        'Restriction.Location' = $null  # Restrictions.RestrictionInfo.Locations
        'Restriction.Zone' = $null  # Restrictions.RestrictionInfo.Zones
    }
}

function Get-SkuList {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string] $Location,

        [Parameter(Mandatory = $false)]
        [ValidateSet('VirtualMachine', 'DedicatedHost', 'Disk', 'AvailabilitySet')]
        [string] $ResourceType = 'VirtualMachine'
    )

    switch ($ResourceType) {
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

                return [PSCustomObject] $entry
            }
        }

        'AvailabilitySet' {
            $filterResourceType = 'availabilitySets'
            $getSkuEntry = {
                param (
                    [Parameter(Mandatory = $true)]
                    [PSCustomObject] $Sku
                )

                $entry = New-AvailabilitySetSkuEntry
                $entry.Name = $Sku.Name
                $entry.Location = $Sku.LocationInfo.Location

                return [PSCustomObject] $entry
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
            $skuEntry = $getSkuEntry.InvokeReturnAsIs($sku)

            # Fill capabilities
            $sku.Capabilities | ForEach-Object -Process {
                $capability = $_
                if ($skuEntry.PSObject.Properties.Name -notcontains $capability.Name) {
                    throw 'Unexpected capability: {0}' -f $capability.Name
                }
                $skuEntry.$($capability.Name) = $capability.Value
            }

            # Fill restrictions
            if ($sku.Restrictions.Count -ne 0) {
                $sku.Restrictions | ForEach-Object -Process {
                    $restriction = $_

                    $propertyName = 'Restriction.{0}' -f $restriction.Type
                    if ($skuEntry.PSObject.Properties.Name -notcontains $propertyName) {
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
                    $skuEntry.$($propertyName) = $restrictionValue
                }
            }

            $skuEntry
        }
    
    return $skuList
}

function Get-VMPriceList {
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

$skuList = Get-SkuList -Location $Location -ResourceType $ResourceType

if ($ResourceType -eq 'VirtualMachine') {
    $vmPriceLookup = @{}
    Get-VMPriceList -Location $Location | ForEach-Object -Process {
        $vmPriceLookup[$_.armSkuName] = $_
    }

    $skuList | ForEach-Object -Process {
        $skuEntry = $_
        $vmPrice = $vmPriceLookup[$skuEntry.Name]

        $skuEntry.RetailPrice = $vmPrice.retailPrice
        $skuEntry.UnitPrice = $vmPrice.unitPrice
        $skuEntry.UnitOfMeasure = $vmPrice.unitOfMeasure
        $skuEntry.CurrencyCode = $vmPrice.currencyCode
    }
}

$skuList
