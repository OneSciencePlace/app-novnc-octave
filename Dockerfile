# The whole build: app-novnc's desktop, with the packages in apt.txt and the
# programs in start.txt (and the hooks in session.d/). To make your own app,
# change those files, not this one (README.md, "Make your own").
#
# The base: app-novnc, pinned by its version and the Docker image's digest.
# A newer app-novnc reaches this app when this line names it.
FROM ghcr.io/onescienceplace/app-novnc:1.2.0@sha256:06feceeb7d675de4a49518b1b8fce29a9d31f73840d8835aea721d71ae29e1bb

COPY . /tmp/osp/
RUN /app/osp/install.sh /tmp/osp
# Build steps of your own, if you need any, go here (a program that is not an
# Ubuntu package, downloaded with ADD --checksum; data; a tutorial file).
RUN /app/osp/finish-build.sh
