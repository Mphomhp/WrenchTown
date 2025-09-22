# .gitpod.Dockerfile
FROM gitpod/workspace-full:latest

USER root

ENV FLUTTER_HOME=/home/gitpod/flutter
ENV PATH="$FLUTTER_HOME/bin:$PATH"

# Install system deps (git, curl, unzip, xz-utils, zip, java) - adjust if needed
RUN apt-get update && \
    apt-get install -y git curl unzip xz-utils zip libglu1-mesa openjdk-11-jdk && \
    rm -rf /var/lib/apt/lists/*

# Get Flutter (stable channel)
RUN git clone -b stable https://github.com/flutter/flutter.git $FLUTTER_HOME --depth 1

# Make flutter executable in PATH and accept licenses by running doctor once
RUN /bin/bash -lc "$FLUTTER_HOME/bin/flutter doctor -v || true"

# Install Node 18 (needed for firebase-tools via npm) and firebase-tools
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && apt-get install -y nodejs && \
    npm install -g firebase-tools

# Switch back to non-root user
USER gitpod
