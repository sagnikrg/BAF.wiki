**Introduction:**

So this is really kinda specific to my kinda stuff, which necessarily means for codes/projects that heavily deal with disorder/impurity averages in large scales.

Usually it means I run basically the same codes for different set of parameter(s) ["A Phase-Space Scan"], and over very-many iterations ["Disorder Relisations"]. Normally in this codes, physically relevant quantities are obtained by averaging over iterations, once "enough" (usually many!) of them are obtained.

This is very HTC friendly but normally, (especially when it comes to simulations that are time-consuming to generate) till now I was saving the raw-data for each iteration directly, and also generating the relevant avg on the fly for the batch. 

But turns out this is actually super bootstrap unfriendly, which, since I am super-lazy, would also like to be done on-the-fly!

Also, copying the whole raw-data of various batches locally and then running a second set of codes to do boot-strap is an extremely annoying, borderline time consuming, and seems-to-be-a-kind-of-step-that-totally-should-be-script-get-riddable, and-once-you-figure-it-out-solves-the-issue-for-ever-kinda job. That's the aim, and we are gonna spend some time on that here!

Here's what I am looking for ideally!

**A Flowchart:**

![](./images/flowchart_baf_1.png)