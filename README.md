# app-novnc-octave

[GNU Octave](https://octave.org), the numerical computing language and
environment (largely compatible with MATLAB), on a Linux desktop that runs in
a container and shows up in a browser tab. It is made for shared research
computing systems: one image that works at many HPC centers, where many
people's sessions run side by side on the same machines and each stays private
to the person who started it.

It is also **the example to copy** for a desktop app. To put another program
on the desktop, you change a list of package names and the command that starts
it. You don't need the command line, Docker, or to know how the image is
built.

This repository builds the image `ghcr.io/onescienceplace/app-novnc-octave`
and its Apptainer copy, `ghcr.io/onescienceplace/app-novnc-octave-sif`. It is
built on [app-novnc](https://github.com/OneSciencePlace/app-novnc), OSP's
desktop.

## Try it

You need Docker. In a terminal, from a folder you are happy to work in:

```bash
docker run --rm --user "$(id -u):$(id -g)" \
  -p 127.0.0.1:6080:6080 -e OSP_APP_BIND=0.0.0.0 \
  -v "$PWD:/data" \
  ghcr.io/onescienceplace/app-novnc-octave:latest
```

Among the first lines it prints is one like
`[session] entry path: /?token=3f9c…`. Open `http://localhost:6080` followed by
that path. The token in it is a password for this one session: don't share the
link. `-v "$PWD:/data"` makes that folder the working directory, so what you
save there is still on your computer after the container stops. To stop,
press Ctrl+C, or log out of the desktop.

## Using it

- **Octave opens by itself**, in the working directory. Closing it leaves the
  desktop; the desktop menu starts it again.
- **The desktop menu** opens with a click on the desktop's background, or a
  right click (on a Mac, Control and a click) on the bar at the bottom. It has
  Octave, a terminal and **Log out**, which ends the session.
- **The box at the bottom right** shows the session's time left, amber with
  10 minutes left and red with 2; its **End session** also ends the session.
- **Closing the tab does not end the session.** Open the same link again and
  your windows are where you left them.
- **Save your work in the working directory.** The home directory, where
  Octave keeps its settings and history, is private to the session and starts
  empty each time.
- **Plots** are drawn by Octave's Qt graphics with software OpenGL.
  `print -dpng`, `-dpdf` and `-deps` work; packages from Octave Forge are not
  installed (`pkg install` needs the internet and a compiler, which compute
  nodes often lack).

## On OSP

On OSP you start the app from the portal, which runs the container on a
cluster or cloud machine and gives you a private `https://` link to the
desktop. To set the app up in a portal, follow app-novnc's
[osp-app-setup.md](https://github.com/OneSciencePlace/app-novnc/blob/main/docs/osp-app-setup.md)
with this image's name.

## Make your own

All of it happens in GitHub's web pages:

1. On this repository's page, click **Use this template** > **Create a new
   repository**, owned by `OneSciencePlace`, named
   `app-novnc-<your program's name>`.
2. Edit `apt.txt`: your program's Ubuntu 26.04 packages, one per line, in
   place of Octave's. Find the names on
   [packages.ubuntu.com](https://packages.ubuntu.com) (Ubuntu 26.04 is
   "resolute").
3. Edit `start.txt`: the command that starts your program, in place of
   `octave --gui`.
4. Delete `session.d/50-octave-settings.sh`: it holds Octave's settings.
5. Wait for the build in the **Actions** tab (10 to 20 minutes), and read its
   `WARNING` lines: most of them mean a program that will not start.
6. Make a release: `v1.0.0`, or your program's version followed by `-osp1`
   (this repository's first was `v11.1.0-osp1`).

Then ask OSP staff to add it to the portal.
More than a command (a setting, a menu entry, desktop icons, a file manager),
and what your app inherits from app-novnc:
[app-novnc's build-your-own.md](https://github.com/OneSciencePlace/app-novnc/blob/main/docs/build-your-own.md).
OSP staff can help at every step.

## Settings

Set these with `-e NAME=value` (Docker) or `--env NAME=value` (Apptainer). On
OSP, put them in the app form's **Parameters** -> **Environment variables**
box, as `NAME=value`.

| Variable | Default | What it does |
|---|---|---|
| `VNC_GEOMETRY` | `1920x1080` | the size of the desktop, in pixels |
| `LP_NUM_THREADS` | the job's cores | threads the software OpenGL draws plots with |
| `OSP_DESKTOP_TERMINAL` | `1` | `0`: no terminal at the start |

The rest are app-novnc's: its
[how-it-works.md](https://github.com/OneSciencePlace/app-novnc/blob/main/docs/how-it-works.md#variables).

## Files

| File | What it is |
|---|---|
| `apt.txt` | the Ubuntu packages: Octave, its manual, its fonts, a fast BLAS, Ghostscript |
| `start.txt` | the program the desktop starts: `octave --gui` |
| `session.d/50-octave-settings.sh` | Octave's settings for a new home: no first-run wizard, no connection to octave.org at the start |
| `Dockerfile` | three steps on app-novnc, the same for every desktop app made from this one |
| `.github/workflows/build-and-push.yml` | builds the image and its `.sif` on every commit to `main` and every release; the same file in every `app-*` repository |
| `OVERVIEW.md` | the short description shown to users |

How the desktop works, how to test an image on your own computer, and how OSP
runs it are in [app-novnc](https://github.com/OneSciencePlace/app-novnc)'s
`docs/`.
