# AzModule installation for safety
Install-Module -Name Az -Scope CurrentUser -Repository PSGallery -Force

# Connecting the Azure Account
Connect-AzAccount

# Define the list of resource groups to delete
$resourceGroups = @(
    # "Place of RG Name1",
    # "Place of RG Name2"
)

foreach ($rg in $resourceGroups) {
    try {
        # Check if the resource group exists
        $exists = Get-AzResourceGroup -Name $rg -ErrorAction SilentlyContinue
        if ($null -ne $exists) {
            Write-Host "Deleting resource group: $rg" -ForegroundColor Yellow
            Remove-AzResourceGroup -Name $rg -Force -AsJob
        }
        else {
            Write-Host "Resource group '$rg' does not exist." -ForegroundColor Red
        }
    }
    catch {
        Write-Host "Error deleting resource group '$rg': $_" -ForegroundColor Red
    }
}

Write-Host "Deletion commands submitted." -ForegroundColor Green
