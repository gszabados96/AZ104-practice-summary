# Connecting to Azure account
Connect-AzAccount -UseDeviceAuthentication

# Creating the test RG for VM deployment
New-AzResourceGroup 
    -ResourceGroupName "GyulaRGTestVM1" 
    -Location "westeurope"

#Creating the VM for the testing
$Credential = Get-Credential

New-AzVm 
    -ResourceGroupName "GyulaRGTestVM1" 
    -Name "myVM" -Location "westerneurope" 
    -VirtualNetworkName "GyulaVnetTestVM1" 
    -SubnetName "GyulaSubnetTestVM1" 
    -SecurityGroupName "GyulaNSGTestVM1" 
    -PublicIpAddressName "GyulaPublicIPTestVM1" 
    -Credential $credential