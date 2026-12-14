                            Azure Storage

1, STORAGE ACCOUNT CREATED -> gyulastorageaccount1

2, DATA STORAGES:
    2/a, Container -> named it basiccontainer1, and for now, it is set to Archive tier and only contains the WoW launncher. Will
        add different directories to create a structure for better navigation.

    2/b, Classic file shares -> named it gyulaclassicfilesharetest, it is currently set to Cool tier and the soft delete is
        modified to be 365 days. A few files have already been uploaded there.

    2/c, Tables -> named it excelstorage, will be used to store all the excel files there.


3, DATA MANAGEMENT:
    3/a Redundacy -> set to LRS.

    3/b Data protection -> enabled soft delete for containers after 30 days, and also enabled permanent delete for soft deleted
        items. For Tracking, versioning for blobs has also been enabled.

    3/c Lifecycle management -> created a rule named gyulaStorageLifecycleManagement and limited it to blobs with filters.
            Blob type is set to block blobs and subtype is set to base blobs and versions.
        3/c/1 -> for Base blobs, I've set the rule that if they were modified more, than 7 days ago, then the blob can be
            deleted.
                 for Versions, if they were created more, than 30 days ago, they will be moved to the cold storage.

    
4, SETTINGS:
    4/a Configurations -> enabled the Managed Identity for SMB and also allowed Allow cross-tenant user-bound user delegation SAS
        Blob access tier has also been modified to Cold.


5, MICROSOFT AZURE STORAGE EXPLORER:
    5/a, Downloaded MASA to connect it with my Azure account, and manage the storage there as well.
    5/b, I've attached MASA to a resource, by chosing that option, selecting Azure account, and then entering the Storage account
        name and Storage Key (both of them are found under "Storage Center -> clicking on the storage account -> Security + Net
        working -> Access Keys -> Show Key). After that, I've added the Storage Account, which now displays in MASA.
    5/c, Created blob containers for different departments with adding Stored Access Policies (e.g. Write, Read and Add).
    5/d, Created file shares for different department swith adding Stored Access Policies (e.g. Write, Read and Add).

    NOTE!: I've checked in Azure, and all the added Containers/File Shares/Queues and Tables have replicated from Azure Storage
        Explorer.