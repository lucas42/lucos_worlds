# Test-only layer on top of the real, patched lucos_worlds_web image (built
# separately — see build-and-run.sh): adds this single unit test file so it
# can run against InfoController.php exactly as baked into the image (at
# /theme-source/lucos/InfoController.php — see the Dockerfile's
# `COPY theme/lucos /theme-source/lucos`), the genuine shipped artifact, not
# a stand-in copy.
#
# A build-time COPY, not a docker-compose bind-mount, for the same reason as
# test/oidc-es256/web.Dockerfile: CircleCI's setup_remote_docker runs the
# Docker daemon on a separate remote host with no access to this job's
# checked-out files, so a bind-mounted source path silently resolves to an
# empty directory there.
ARG BASE_IMAGE
FROM ${BASE_IMAGE}
# The base image doesn't ship phpunit, so this layer brings its own.
RUN curl -fsSLo /tmp/phpunit.phar https://phar.phpunit.de/phpunit-12.5.50.phar \
    && echo "8992d931a6f4bdf9b7ed6794f048c7279a55f0480793cf706b18bed7cae1377c  /tmp/phpunit.phar" | sha256sum -c -
COPY InfoPayloadTest.php /tmp/InfoPayloadTest.php
