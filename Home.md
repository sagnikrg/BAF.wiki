Welcome to the BAF wiki!

## Starting Notes:

For past 1.5 years I have been putting some serious effort in standardizing and wherever possible automatizing computation, data generation and automated documentation of them to modern data standards. 

(For some of the current guidelines refer to https://ml4q.de/rdm/). 


These efforts largely relates to Julia, and has been scattered in the following three repositories..

1. https://github.com/sagnikrg/.header
2. https://github.com/sagnikrg/hdf5-automation
3. https://github.com/sagnikrg/BAF

Of-late there has been some discussions into collecting all of this and streamline them into a standard cluster-wide workflow, or at least towards it... so I am starting this wiki. 

This repo primarily deals with transferring and executing codes (pre-written and pre-optimised in other dedicated repos) in the cluster, so I thought this is a good place to kick-start the documentation for a general structural workflow. 


There is obviously a possibility of eventually coming up with a .template and filtered version of the workflow in the end, when that happens some wikis will eventually will be copied over there!


## Some Works in Progress:

**Julia Automation:** 

Coming up with a full proof way to make data reproducible and more importantly having the source code, and enough resources on specifying the enviroment has been a long standing pain, and tbh there is still no full-proof, system indpendent way of doing this, that I manage to come up with...

Seems like for the sake of time the following approach to the same is a decent idea.

1. For simple codes, that uses only very standard modules (the details of which can be stored with Pkg), and only a few functions, the best way to do this is actually having everything in one big code file, and have that up as an attribute in the HDF5 file. (for eg codes in repos aderson-metastability, half-chain-ee, even maybe info-lattice-fisher-information)
![](https://img.shields.io/badge/automation-under_active_work-yellow)

2. For more complicated codes with complicated dependancies on homebrew functions (mbl-dtc, polfed), I am still not sure whats the best way to go,

- 2.1. Option 1 is to have the codes up as a package, and then basically one can do option 1.
    ![](https://img.shields.io/badge/automation-not_started-orange)
- 2.2. There seems to be another way to do the same but locally using .toml files for julia.
    ![](https://img.shields.io/badge/automation-not_started-orange)

With time I am gonna try all of these, in this order, and correspondingly update the wiki. I am going to add badges to quickly identify what status it is in! 

For the sake of time, starting with stuff that can be done with option 1. More soon!



**Folder-ing:**

Within the BAF we already moved to having dedicated folders for different simulations, to minimise accidental interefering. This is implemented for the newer repos, but the older repos has to be upgraded to the standard; maybe I am gonna maintain this with repo-wise list of status.

| Repo                          | Status                         |   
|:------------------------------|:-------------------------------|
| anderson_metastability        |![](https://img.shields.io/badge/refoldering-implemented-brightgreen)|
| info_lattice_fisher_info      |![](https://img.shields.io/badge/refoldering-implemented-brightgreen)|
| opo                           |![](https://img.shields.io/badge/refoldering-incomplete-orange)|
| mbl_dtc                       |![](https://img.shields.io/badge/refoldering-to_start-yellow)|
| polfed                        |![](https://img.shields.io/badge/refoldering-code_not_imported-red)|
| sff                           |![](https://img.shields.io/badge/refoldering-to_start-yellow)|
| half_chain_ee                 |![](https://img.shields.io/badge/refoldering-code_not_imported-red)|
| flatiron                      |![](https://img.shields.io/badge/refoldering-code_not_imported-red)|


**.template/wiki:**

uuuu, I forgot, eventually since this is the first wiki to be standardised, ultimately I am also gonna use a scraped version of this to come up with the .template for wikis! 


**Some More Wiki Wishlists**
- Status Badges (_ofc!_) ![](https://img.shields.io/badge/implemented-brightgreen)
- A cool Sidebar? (not sure what yet) ![](https://img.shields.io/badge/pending-red)
- More functional Footer? ![](https://img.shields.io/badge/pending-red)
- How to do proper subpages? ![](https://img.shields.io/badge/to_be_figured-yellow)

## Other Updates

-   Eventually I am gonna get rid of all the gitlab wikis, if a complete automation is not possible.. 


-------------------------

## General Checklist for Softwares/Wishlist:


| What ()/Where()   | Native Windows                                        | WSL                                                   | BAF                            |    
|:------------------|:------------------------------------------------------|:------------------------------------------------------|:-------------------------------|
| WSL version       | --.whatevertfmicrosoft.--                             | 2.6.3.0                                               | --                             |
| OS                | 11.whatevertfmicrosoft.01                             | 24.04 LTS                                             | Debian 12 (?)                  |
| juliaup           |                                                       |                                                       |                                |
| **julia**         |                                                       |                                                       |                                |
|       1.9.4:      |![](https://img.shields.io/badge/avl-green)            |                                                       |![](https://img.shields.io/badge/avl-green)|
|       1.10.10:    |![](https://img.shields.io/badge/avl-green)            |                                                       |![](https://img.shields.io/badge/avl-green)|
|       1.11.1:     |![](https://img.shields.io/badge/avl-green)            |![](https://img.shields.io/badge/avl-green)            |![](https://img.shields.io/badge/default-brightgreen)|
|       1.11.7:     |![](https://img.shields.io/badge/default-brightgreen)  |![](https://img.shields.io/badge/default-brightgreen)  |![](https://img.shields.io/badge/avl-green)|
|       1.12.6:     |![](https://img.shields.io/badge/avl-green)            |![](https://img.shields.io/badge/avl-green)            |                                |

