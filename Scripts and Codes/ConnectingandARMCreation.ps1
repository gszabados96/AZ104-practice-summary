Clear-Host

Connect-AzAccount 

New-AzResourceGroup -Name "gyulargtest1" -Location "westeurope"
$templateFile="azuredeploy.json"
$today=Get-Date -Format "MM-dd-yyyy"
$deploymentName="blanktemplate-"+"$today"
New-AzResourceGroupDeployment -Name $deploymentName -TemplateFile $templateFile

Get-AzResourceGroup -Location westeurope |
  Sort-Object ResourceGroupName |
    Format-Wide ResourceGroupName -Column 4

<# Error message for New-AzResourceGroup:
New-AzResourceGroup: The provided location 'Hungary Central' is not available for resource group. List of available regions is 
                        'eastasia,southeastasia,austriaeast,australiaeast,australiacentral,australiacentral2,australiasoutheast,
                        belgiumcentral,brazilsouth,canadacentral,canadaeast,switzerlandnorth,chilecentral,denmarkeast,
                        ermanywestcentral,eastus2,eastus,centralus,northcentralus,francecentral,uksouth,ukwest,indonesiacentral,
                        israelcentral,centralindia,southindia,jioindiawest,indiasouthcentral,italynorth,japaneast,japanwest,koreacentral,
                        koreasouth,malaysiawest,mexicocentral,northeurope,norwayeast,newzealandnorth,polandcentral,qatarcentral,
                        spaincentral,swedencentral,uaenorth,westcentralus,westeurope,westus2,westus,southcentralus,westus3,
                        southafricanorth,westindia,jioindiacentral'.
StatusCode: 400
ReasonPhrase: Bad Request
OperationID : 566b3d5c-4ee5-4cff-915c-1d8ab4b1629d#>