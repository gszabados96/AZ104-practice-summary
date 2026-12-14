1, Connecting to Azure -> Connect-AzAccount
    IF EM -> "WARNING: Interactive authentication is not supported in this session, please run cmdlet 'Connect-AzAccount -UseDeviceAuthentication'."
        THEN -> use "Connect-AzAccount -UseDeviceAuthentication"

        Result: Receiving the message "[Login to Azure] To sign in, use a web browser to open the page https://login.microsoft.com/device and enter the code LW3S2KGTS to authenticate."
            -> After clicking on website, you'll need to enter the code provided -> see further result in Screenshot Proof folder.