# Alpine Linux base image
FROM alpine:3.24.1

# Maintainer
LABEL org.opencontainers.image.authors="Mohamed Amine JLASSI <medejlassi@gmail.com>"

# Define build arguments for user and group configuration
ARG UID=1000
ARG GID=1000
ARG USER=genieacs
ARG GROUP=genieacs

# Install Node.js, npm, and Tini 
RUN apk add --no-cache npm nodejs tini

# Create a dedicated system group and user, and set up necessary directories for extensions, TLS certificates, and logs
RUN addgroup -g ${GID} ${GROUP} && \
    adduser -S -u ${UID} ${USER} -G ${GROUP} -h /opt/genieacs ${USER} && \
    mkdir -p /opt/genieacs/ext /opt/genieacs/tls /var/log/genieacs

# Set the working directory for subsequent commands
WORKDIR /opt/genieacs

# Initialize a basic package.json, install GenieACS without development dependencies, fix file ownership, and clear the npm cache
RUN npm init -y && \
    npm install genieacs@1.2.16 --omit=dev && \
    chown -R ${USER}:${GROUP} /opt/genieacs /var/log/genieacs && \
    npm cache clean --force

# Switch to the non-root user for enhanced security
USER ${USER}

# Set environment variables for the MongoDB connection string and the extensions directory
ENV GENIEACS_EXT_DIR="/opt/genieacs/ext"

# Use Tini as the entrypoint to handle process signals properly
ENTRYPOINT ["/sbin/tini", "--"]

# Start the GenieACS CWMP service using Node.js
CMD ["node", "node_modules/genieacs/bin/genieacs-cwmp"]
