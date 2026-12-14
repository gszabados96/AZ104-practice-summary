# Connecting to AzAccount
Connect-AzAccount

# Checking the RG Name
$ResourceGroupName = Read-Host "Enter the Resource Group name"

# Prompt to confirm deletion
$confirm = Read-Host "Are you sure you want to delete '$ResourceGroupName'? (Y/N)"

if ($confirm -eq "Y")
{
    Write-Host "Deleting Resource Group..." -ForegroundColor Yellow

    # Delete Resource Group
    Remove-AzResourceGroup -Name $ResourceGroupName -Force

    Write-Host "Waiting for deletion to complete..." -ForegroundColor Cyan

    # Checking every 30 seconds if the RG still exists
    do {
        Start-Sleep -Seconds 30

        $rg = Get-AzResourceGroup -Name $ResourceGroupName -ErrorAction SilentlyContinue

        if ($rg) {
            Write-Host "Resource Group still exists. Checking again..." -ForegroundColor Yellow
        }

    } while ($rg)

    Write-Host "Resource Group has been successfully deleted." -ForegroundColor Green
}
else
{
    Write-Host "Deletion cancelled." -ForegroundColor Red
}