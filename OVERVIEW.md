# GNU Octave

## What it is

GNU Octave, a language and environment for numerical computing, largely
compatible with MATLAB, on a Linux desktop that runs on a remote machine and
appears in your browser tab. Octave's own window opens by itself: its command
window, editor, file browser, variable editor and plots.

Nothing is installed on your side. Any modern browser works, and the session
survives you closing the tab: reopen the link and your windows are where you
left them.

## Use cases

- Running MATLAB-style scripts and numerical work next to data on a cluster,
  without a MATLAB license.
- Teaching numerical methods with a ready environment that students reach
  through a link.
- Interactive plotting and exploration of results produced by batch jobs.

## What's included

- GNU Octave 11.1 with its graphical interface, its manual and Qt plots.
- A fast BLAS (OpenBLAS) for matrix operations.
- A terminal, and a desktop menu.

Octave Forge packages are not included.

## Where it can run

- **On your own computer**, through Docker.
- **On a research cluster**, through Apptainer/Singularity, as an interactive
  job on a compute node.
- **Through a science gateway**, which starts the session and hands you the
  link.

## Getting started

Open the link the gateway gives you. Save your work in the working directory
Octave opens in: the home directory starts empty in every session. To end the
session, choose **End session** in the box at the bottom right, which also
shows the time left, or **Log out** in the desktop menu (a click on the
desktop's background, or a right click on the bar at the bottom).
