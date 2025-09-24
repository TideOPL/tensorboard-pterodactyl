FROM schafo/tensorboard

LABEL maintainer="Launchpad AI <hello@launchpadlabs.uk>"

# If needed, install any extras (e.g. additional Python libs)  
# RUN pip install some-package

# Ensure the `container` user exists
RUN adduser --disabled-password --gecos "" -h /home/container container \
    && chown -R container:container /home/container

USER container  
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/bin/bash", "/entrypoint.sh"]
