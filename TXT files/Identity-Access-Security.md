IDENTITY:
1, User Creation
    1. I've tried bulk creating users, but didn't work -> see in ERRORS.


ACCESS:
1, 


SECURITY: 
    1, Microsoft Defender for Cloud (MD4C for later) has been enabled on the subscription and resources.
    2, In Storage accounts, I've had to generate SAS (Shared Access Signature) keys for customers to read some data.
        2/a, as they've only requested to READ the given data for 2 days, I've set with only "READ" permission for the
            Blobs, for the next 24 hours.
            The generated keys have been provided to the customers via E-mails.
    3, Within Entra ID, I've made sure that the tenants only have the built-in roles assigned to their profiles, that are needed
        for their work, adhering to the Zero Trust model.




ERRORS: 
    1. Bulk creation failed without error messages -> Although there was an error in the CSV (e-mail format and first name didn't match the full name), I've fixed that error, but the same issue happen -> REMINDER to investigate later.