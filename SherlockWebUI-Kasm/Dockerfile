FROM kasmweb/ubuntu-noble-desktop:1.19.0-rolling-daily@sha256:9f729c51a0f5178b00289845970c589bf4068368af331a8f2be26d0dd1e1e345

USER root

# Kasm environment variables
ENV HOME=/home/kasm-default-profile \
    STARTUPDIR=/dockerstartup \
    INST_SCRIPTS=$STARTUPDIR/install
WORKDIR $HOME

# Install system dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates python3-pip python3-venv curl git tor \
    build-essential libjpeg-dev zlib1g-dev libpng-dev && \
    rm -rf /var/lib/apt/lists/*

# Create virtual environment and install Python dependencies (including Sherlock v0.15.0)
RUN python3 -m venv /app/venv
WORKDIR /app
COPY requirements.txt .
RUN . /app/venv/bin/activate && \
    pip install --no-cache-dir -r requirements.txt

# Copy application and startup script
COPY app.py custom_startup_sherlock.sh /app/
RUN mkdir -p $STARTUPDIR && \
    mv /app/custom_startup_sherlock.sh $STARTUPDIR/custom_startup.sh && \
    chmod +x $STARTUPDIR/custom_startup.sh

# Smoke test: verify key tools are present
RUN /app/venv/bin/pip show sherlock-project > /dev/null && \
    /app/venv/bin/python -c "import streamlit" && \
    which tor

# Fix permissions for Kasm profiles
RUN chown -R 1000:0 /home/kasm-default-profile /app

# Switch to persistent user profile
ENV HOME=/home/kasm-user
WORKDIR $HOME
RUN mkdir -p $HOME && chown -R 1000:0 $HOME

USER 1000
# Kasm will auto-execute custom_startup.sh
