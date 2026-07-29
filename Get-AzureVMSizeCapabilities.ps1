#Requires -Version 7
#Requires -Modules @{ ModuleName = 'Az.Compute'; ModuleVersion = '11.7.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [string] $Location
)

$params = @{}
if ($PSBoundParameters.ContainsKey('Location')) {
    $params.Location = $Location
}
Get-AzComputeResourceSku @params |
    Where-Object -Property 'ResourceType' -EQ -Value 'virtualMachines' |
    ForEach-Object -Process {
        $sku = $_

        $skuInfo = [ordered] @{
            Name            = $sku.Name
            Tier            = $sku.Tier
            Size            = $sku.Size
            Family          = $sku.Family
            #Kind            = $sku.Kind
            #Capacity        = $sku.Capacity
            Location        = $sku.LocationInfo.Location
            Zones           = $sku.LocationInfo.Zones -join ', '
            #ApiVersions     = $sku.ApiVersions
            #Costs           = $sku.Costs

            # Restrictions
            #Restrictions           = $sku.Restrictions
            #RestrictionInfo        = $sku.RestrictionInfo
            'Restriction.Location' = $null
            'Restriction.Zone'     = $null

            # Capabilities
            'AcceleratedNetworkingEnabled' = $null
            'ACUs' = $null
            'CachedDiskBytes' = $null
            'CapacityReservationSupported' = $null
            'CombinedTempDiskAndCachedIOPS' = $null
            'CombinedTempDiskAndCachedReadBytesPerSecond' = $null
            'CombinedTempDiskAndCachedWriteBytesPerSecond' = $null
            'ConfidentialComputingType' = $null
            'CpuArchitectureType' = $null
            'DiskControllerTypes' = $null
            'EncryptionAtHostSupported' = $null
            'EphemeralOSDiskSupported' = $null
            'GPUs' = $null
            'HibernationSupported' = $null
            'HyperVGenerations' = $null
            'LowPriorityCapable' = $null
            'MaxDataDiskCount' = $null
            'MaxNetworkInterfaces' = $null
            'MaxResourceVolumeMB' = $null
            'MaxWriteAcceleratorDisksAllowed' = $null
            'MemoryGB' = $null
            'MemoryPreservingMaintenanceSupported' = $null
            'NvmeDiskSizeInMiB' = $null
            'NvmeMaxReadBytesPerSecond' = $null
            'NvmeMaxReadIops' = $null
            'NvmeMaxWriteBytesPerSecond' = $null
            'NvmeMaxWriteIops' = $null
            'NvmeSizePerDiskInMiB' = $null
            'OSVhdSizeMB' = $null
            'ParentSize' = $null
            'PremiumIO' = $null
            'RdmaEnabled' = $null
            'RetirementDateUtc' = $null
            'SupportedCapacityReservationTypes' = $null
            'SupportedEphemeralOSDiskPlacements' = $null
            'TrustedLaunchDisabled' = $null
            'UncachedDiskBytesPerSecond' = $null
            'UncachedDiskIOPS' = $null
            'vCPUs' = $null
            'vCPUsAvailable' = $null
            'vCPUsConstraintsAllowed' = $null
            'vCPUsPerCore' = $null
            'VMDeploymentTypes' = $null
        }

        # Restrictions
        if ($sku.Restrictions.Count -ne 0) {
            $sku.Restrictions | ForEach-Object -Process {
                $restriction = $_

                $propertyName = 'Restriction.{0}' -f $restriction.Type
                if ($skuInfo.Keys -notcontains $propertyName) {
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
                $skuInfo.$($propertyName) = $restrictionValue
            }
        }

        # Capabilities
        $sku.Capabilities | ForEach-Object -Process {
            $capability = $_
            if ($skuInfo.Keys -notcontains $capability.Name) {
                throw 'Unexpected capability: {0}' -f $capability.Name
            }
            $skuInfo.$($capability.Name) = $capability.Value
        }

        [PSCustomObject] $skuInfo
    }
