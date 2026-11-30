FROM kasmweb/ubuntu-noble-dind:1.19.0-rolling-daily@sha256:ce6482ac9460e97174c7f0d4f0bcbdd91365cc7fa40d2281199e20d1e6dc2fc9

USER root

# Kasm environment variables
ENV HOME /home/kasm-default-profile
ENV STARTUPDIR /dockerstartup
WORKDIR $HOME

######### Customize Container Here ###########

# 1) Install OS packages, clone Slasher & seed backend/.env
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    apt-transport-https \
    curl \
    git \
    gnupg \
    wget \
    python3 \
    python3-pip \
    zenity \
    docker-compose && \
    rm -rf /var/lib/apt/lists/* && \
    git clone --depth 1 https://github.com/hexastrike/slasher.git /opt/slasher && \
    cd /opt/slasher && \
    git checkout 47ce2295153c7abe3f6b09bcb31885c617ec60f2 && \
    cd / && \
    cp /opt/slasher/template.env /opt/slasher/backend/.env

# 2) Install Python dependencies in a venv
RUN python3 -m venv /opt/slasher/venv && \
    /opt/slasher/venv/bin/pip install --no-cache-dir \
    -r /opt/slasher/backend/requirements.txt

# Smoke test: verify Slasher Django installation
RUN /opt/slasher/venv/bin/pip show Django > /dev/null && test -d /opt/slasher

# 3) Copy the custom startup script
COPY custom_startup_slasher.sh $STARTUPDIR/custom_startup.sh
RUN chmod +x $STARTUPDIR/custom_startup.sh

# 5) Fix permissions for the non-root user
RUN chown -R 1000:0 /opt/slasher && \
    chown -R 1000:0 $HOME && \
    $STARTUPDIR/set_user_permission.sh $HOME

######### End Customizations ###########

# Switch to persistent user profile & non-root
ENV HOME /home/kasm-user
WORKDIR $HOME
RUN mkdir -p $HOME && chown -R 1000:0 $HOME
USER 1000
