Connect-AzAccount

$ResourceGroupName = "GyulaRGTesting1"

$StorageAccountParameters = @{
    ResourceGroupName = $ResourceGroupName
    Name              = "gyulastorageaccount2"
    Location          = "northeurope"
    SkuName           = "Standard_LRS"
    Kind              = "StorageV2"
}

New-AzStorageAccount @StorageAccountParameters

Get-AzStorageAccount `
    -ResourceGroupName $ResourceGroupName `
    -Name $StorageAccountParameters.Name