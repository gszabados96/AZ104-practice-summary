# AZ-104 / Azure Administrator practice lab
I've created this repository to takes notes about AZ-104 and my Azure projects.

# Key objectives:
    1, Deploy and maintain an usable Azure infrastructure (including resources, RGs, VNets, VMs etc...)
    2, Create proper security and identity control.
    3, Upgrade my existing Powershell scripting knowledge, as well as learn automation.


# Actions taken:
       1, I've investigated and found that I had 3 active resource groups (HoneyPot_Lab, NetworkWatcherRG and
            RG_Web_Server) -> I've deleted the groups to save costs are resources.
       2, Created a Virtual Machine in Azure named gszabadosTesting, and also configured it to be in a nearly
            region with good availability. 
            2/a Username and pw has been added with inbound ports 22
            2/b Default image has been chosen for the disk
            2/c An already existing vnet has been added.
            2/d Custom rules have been enabled.
            TODO -> Create, disable and delete VM-s via scripts.
       3, Created a Virtual Network named gszabadosVnet
            3/a Allowed Virtual Network Encryption and Azure Firewall (gszabadosVnet-Firewall)
            3/b When setting up the IP addresses, modified the default from 0.0.0.0 to 123.235.0.0
       4, Created and Deleted Resource Groups, both manually and via scripts (see in Scripts and Codes folder)
            4/a Video recordings were made of the scripts and results (see in Screen recordings folder)
            TODO -> modify the scripts to automatically check if the RG-s have been created or deleted.
    

# Lessons learned:
    1, When trying to delete a resource group, I've encountered this EM: "The resource group HoneyPot_Lab is
        locked and can't be deleted." -> Manually unlocked and deleted the resource.
    2, I haven't deleted the unused resource, which has resulted in a "massive" billing cost (screenshot is attached)
    3, When using the New-AzResourceGroup command, for the -Location parameter, there are specific regions that are to be names,
        and simply using "Hungary Central" is not an option (see locations and error message in ConnectingandARMCreation.ps1 script).


# Author
    Gyula Szabados
    LinkedIn Profile: www.linkedin.com/in/gyula-szabados-83b889277