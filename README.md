# Adventure Guy (Toybox Game Jam)

A game with heavy inspirations from The Legend Of Zelda and Adventure (Atari 2600) made for Tom Hall's Toy Box Jam 2023

Made in GameMaker 8.2 (A community mod of GameMaker 8.1)

Programmed by: [Nhaselton](https://github.com/nhaselton) & [Pikakid98](https://pikakid98.github.io)
\
Level Design by: [Pikakid98](https://pikakid98.github.io)

The original repo with some older tags can be found at [Nhaselton](https://github.com/nhaselton/Toybox)

# Building instructions
To build this, you require the following tools

[GameMaker 8.2](https://gm82.cherry-treehouse.com/)
\
[GNU Make](https://www.gnu.org/software/make/) `Optional for Windows but recommended`
\
[7-Zip](https://7-zip.org)
\
[WINE](https://winehq.org) `Not required for Windows. Linux and Mac (Untested) only`
\
[ImageMagick](https://imagemagick.org/) `Required for icon converting on Linux`
\
[GNU Wget](https://www.gnu.org/software/wget/) `Only needed for Linux version`

<details>
<summary>Additional notes for Windows users</summary>

# You require additional dependencies

[MSYS2](https://msys2.org) `Windows only. Optional but recommended`

# Note that Windows users do NOT require WINE

If you prefer to have MSYS2 installed somewhere other than `C:\msys64`, Please create a symlink to that directory otherwise you will get an error. In addition to GameMaker 8.2 as it must be installed to `C:\users\<your-username>\AppData\Roaming\GameMaker8.2`. You should also be aware that MSYS2 does not come with the required tools. To make sure everything is installed, run:

```
pacman -Syu
pacman -S 7z git make wget imagemagick
```

</details>

```
git clone https://github.com/pikakid98-games/adventure-guy.git
cd adventure-guy
make all
```

Alternatively, if you only want the build for your OS, you can use `make build_win` for Windows and `make build_lin` for a WINE wrapper version for Linux

###### Mac is not supported as I haven't tested it
