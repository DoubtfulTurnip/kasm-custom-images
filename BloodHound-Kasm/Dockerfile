FROM kasmweb/ubuntu-noble-dind:1.19.0-rolling-daily@sha256:ce6482ac9460e97174c7f0d4f0bcbdd91365cc7fa40d2281199e20d1e6dc2fc9

USER root

# Set Kasm environment variables
ENV HOME /home/kasm-default-profile
ENV STARTUPDIR /dockerstartup
ENV INST_SCRIPTS $STARTUPDIR/install
WORKDIR $HOME

######### Customize Container Here ###########

# Refresh the CA bundle first so every HTTPS download below is verified against it.
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libnotify-bin && \
    rm -rf /var/lib/apt/lists/*

# Create a working folder for BloodHound and download the docker-compose YAML file (pinned commit).
RUN mkdir -p /bloodhound && \
    curl -fL "https://raw.githubusercontent.com/SpecterOps/bloodhound/53390eb902a0a2040c9aa2fceab5197d0217d388/examples/docker-compose/docker-compose.yml" \
    -o /bloodhound/docker-compose.yml

# Smoke test: verify docker is available and compose file was downloaded
RUN which docker && test -f /bloodhound/docker-compose.yml

# Copy the custom startup script into the container.
COPY custom_startup_bloodhound.sh $STARTUPDIR/custom_startup.sh
RUN chmod +x $STARTUPDIR/custom_startup.sh

######### End Customizations ###########

# Fix permissions for Kasm's default profile.
RUN chown 1000:0 $HOME && \
    $STARTUPDIR/set_user_permission.sh $HOME

# Switch HOME to the persistent user profile.
ENV HOME /home/kasm-user
WORKDIR $HOME
RUN mkdir -p $HOME && chown -R 1000:0 $HOME

USER 1000
