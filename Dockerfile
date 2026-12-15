# The whole build: app-novnc's desktop, with the packages in apt.txt and the
# programs in start.txt (and the hooks in session.d/). To make your own app,
# change those files, not this one (README.md, "Make your own").
#
# The base: app-novnc, pinned by its version and the Docker image's digest.
# A newer app-novnc reaches this app when this line names it.
FROM ghcr.io/onescienceplace/app-novnc:1.1.1@sha256:82cb3946a2c6a32cd1c1473f5bd7f5291071cbe3a781751e5a2709466ffe7fbb

COPY . /tmp/osp/
RUN /app/osp/install.sh /tmp/osp
# Build steps of your own, if you need any, go here (a program that is not an
# Ubuntu package, downloaded with ADD --checksum; data; a tutorial file).
RUN /app/osp/finish-build.sh
