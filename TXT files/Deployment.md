ALWAYS OPEN IN NEW TERMINAL !! (Powershell)

$templateFile="azuredeploy.json"
$today=Get-Date -Format "MM-dd-yyyy"
$deploymentName="addnameparameter-"+"$today"
New-AzResourceGroupDeployment 
    -Name $deploymentName 
    -TemplateFile $templateFile 
    -storageName {unique name of RG, but with lowercase letters and the " character}

This is for deploying the ARM Template.