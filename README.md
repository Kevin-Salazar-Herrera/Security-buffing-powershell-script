User must keep in mind this was configured for a specific roofing company (no sensitive information exposed) and as such will require tweaking. 




    Item 1 Remove Admin
    
Doing this disables Admin from being an accessible account. This also leaves it preserved for emergencies.


    Item 2 Making Bobby Bojangles an admin

Sets in place an admin to run in charge of things. This is good because an administrator needs to be active, especially since we deactivated the system built one. 


    Item 3 HR perms

HR handles sensitive information regarding every single employee. Very sensitive information. So their folder is restricted with access given only for them (in terms of other general users).

 
    Item 4 Finance/Active Jobs perms

Doing the same thing we did with HR to Finance and Active Jobs. They handle important financial information so we want that secure. 

 
    Item 5 Restricting anonymous SID enumeration

Anonymous SID enumeration is a vulnerability where unauthenticated users can query for SID’s. This can reveal information regarding a map of the network, admin accounts usernames/group names, and other information regarding system state. 


    Item 6 Disabling Guest account

Having a guest account can act as a back door, a user that hasn’t necessarily been configured like the others. And if you think about it, this is a company specific computer, so there really shouldn’t be any need for a guest to use it. 


    Item 7 Enforce stronger password complexity

Weak passwords can be a major security threat. It a password is too simple or is a basic password that can be found in a brute force cracking wordlist, then might as well not have one. It’s crucial.


    Item 8 Setting a minimum requirement for password length

While we enforce complexity, we also enforce a minimum password length. Length is just as important as complexity. 


    Item 9 Enabling firewalls

Firewalls work wonders to keep threats out. It’s almost useless to put all these measures in place and not have the firewall enabled. 


    Item 10 Disabling SMBv1

In the previous lab I explained how SMBv1 is a unsecure vulnerability. So we disable it. 


    Item 11 Setting an auto screen lock 

If a user walks away from the computer, maybe to use the bathroom, who knows what could happen while they are away. And ya you can have training not to do that, but someone will eventually. One day someone will be so tired and forget. So we set a standard of 5 minutes before autolocking. 


    Item 12 Setting up auto updates

Updates help keep things secure. People can also forget to do updates. This can be bad. So we set up the system to do them automatically. 


    Item 13 Disabling Cortana

Users will not have a definite need for this service. That means it will be a useless service existing on the system, which also means a potential backdoor. Is it probable? Not really, but might as well get rid of a potential threat, especially if it will not even be in use. 


    Item 14 Disabling OneDrive

Same thing as Cortana, fortifying the system by removing one potential option. This also allows for now potential poison to be transferred over from OneDrive or vice versa. 


    Item 15 Disabling Remote Registry Service

Again, this is a work computer to be used on site. There should be no reason why an authorized user/application should be able to view and modify registry settings remotely. Matter of fact the only person doing that would be an attacker, so we remove that potential. 

