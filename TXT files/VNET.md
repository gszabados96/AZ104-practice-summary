                            Virtual Networks

1, Practice done: Created 2 VNets with subnets. 1st one VNet1 has 2 subnets (1st one with starding address of 10.1.0.0/24 and second one starting address of 10.1.1.0/24. ). The VNet2 has 1 Firewall subnet.



2, Errors:
    2/1: Deployment validation failed. Additional details from the underlying API that might be helpful: The template deployment
        failed because of policy violation. Please see details for more information. -> Fixed by checking the available regions (westeurope is not allowed), and created it in the closest one.
    
    2/2: Address prefix 10.0.0.0/26 overlaps with the following prefixes in other subnets: 10.0.0.0/24. Subnets in the same
        virtual network cannot overlap. -> Fixed it by adding 2 subnets for the other Virtual Network.
                        