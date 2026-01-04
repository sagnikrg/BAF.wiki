**Introduction:**

So this is really kinda specific to my kinda stuff, which necessarily means for codes/projects that heavily deal with disorder/impurity averages in large scales.

Usually it means I run basically the same codes for different set of parameter(s) ["A Phase-Space Scan"], and over very-many iterations ["Disorder Relisations"]. Normally in this codes, physically relevant quantities are obtained by averaging over iterations, once "enough" (usually many!) of them are obtained.

This is very HTC friendly but normally, (especially when it comes to simulations that are time-consuming to generate) till now I was saving the raw-data for each iteration directly, and also generating the relevant avg on the fly for the batch. 

But turns out this is actually super bootstrap unfriendly, which, since I am super-lazy, would also like to be done on-the-fly!

Also, copying the whole raw-data of various batches locally and then running a second set of codes to do boot-strap is an extremely annoying, borderline time consuming, and seems-to-be-a-kind-of-step-that-totally-should-be-script-get-riddable, and-once-you-figure-it-out-solves-the-issue-for-ever-kinda job. That's the aim, and we are gonna spend some time on that here!

Here's what I am looking for ideally!

**A Flowchart:**

![](./images/flowchart_baf_1.png)


The main catches depicted here are the following:

1. Instead of one big data file per run, we are splitting the output data files into 
    -   ![](https://img.shields.io/badge/File-__Raw-yellow) (RawData like full eigenspectra), and, 
    -   ![](https://img.shields.io/badge/File__Quantity-__bootstrap-brightgreen) (one for each such quantity)

    
    - 1.1.  The plan is to directly move the ![](https://img.shields.io/badge/File-__Raw-yellow) files to fdi stroage.
    - 1.2.  The ![](https://img.shields.io/badge/File__Quantity-__bootstrap-brightgreen) files are both to be copied to fdi and to $BUDDY.

2.  Once the desired ammount of iterations has been achieved for a quantity, the plan is to run a seperate bootstrap code on the iterations, that produces both the avg and error bars and outputs 
![](https://img.shields.io/badge/Data-__postprocessed-blue)  or simply Data, per quantity.

We then only copy the final output to local_pc. 


The goal of this flow is both to minimise file movement, as well as automating as much of the generation process through reusable scripts. 

## Bootstrap Reference:

To understand wth is bootstrap and how to do it, you can check this  [easy-to-start page](https://dlab.berkeley.edu/news/beginner%E2%80%99s-guide-bootstrap).

I learnt all this finally properly from one of my favorite collaborators @LuisColemna, who apperantly has a Many-Body oriented proper intro. If I manage to dig that up ever, I am gonna add it here!

## Discussion and Status:

For discussion and live status update u can check this git issue:

[![Milestone progress](https://img.shields.io/github/milestones/progress-percent/sagnikrg/BAF/1?label=Milestone%20progress)](https://github.com/sagnikrg/BAF/milestone/1)

 

[![Issue progress](https://img.shields.io/github/issues/detail/progress/sagnikrg/BAF/1?label=Issue%20progress)](https://github.com/sagnikrg/BAF/issues/1)
