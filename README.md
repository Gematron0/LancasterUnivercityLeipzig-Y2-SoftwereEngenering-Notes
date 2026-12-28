# LancasterUniversityLeipzig-Y2-SoftwareEngineering-Notes
notebook containing all of the notes for all corses

# how to launch the notebook
simple, after downloading the git repository, run the command, inside of the same folder as everything else,
```
make all
```
if you get the error "make: .venv/bin/python: No such file or directory
make: *** [Makefile:24: run] Error 127", delete the folder container .venv, and rerun the command

note: if you are running in windows, make files dont exsist, use anaconda, or use Chocolatey or (recomended: use the dev container attached)

its a simple linux dev container with python preinstalled 
to run it, if you are using VSCode
1) go and donwlode the extentions located hear
extentions > Dev Containers (from Microsoft)
extentions > Docker (from Microsoft)
2) press crt+shift+P and find the option Dev Container: Reoped in Dev Container
3) wait untill the container is done, then open a termenal and run ```make all``` command attached to teh docker dontainer
note to step 3) docker will not open the website automaticly, look at the consull, there shule be something that says
"To access the server, open this file in a browser: Or copy and paste one of these URLs:", CRT+clicking on the links will open it to