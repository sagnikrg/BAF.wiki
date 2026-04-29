### basic keygen commands:

ed 25519:

```   
     ssh-keygen -t ed25519 
```

rsa:

```
     ssh-keygen -t rsa -b 4096 
```

These commands generates pairs of private-public keys in ~/.ssh folder with names id_ed25519 and id_rsa. 

The basic command syntax is same for DOS/Linux.

- **Default folder locations:**

     -    Linux: ``` ~/.ssh```
     -    Windows:  ```C:\Users\<Username>\.ssh```


These, (the public keys,) when passed onto servers such as github/gitlab, normally works smoothly.

**Modifier dict:**

-t : type
-b : bit-length (for rsa; minimum one can use is 1024, 4096 is (or more accurately) was standard!)