ARG BASE_IMAGE=registry.access.redhat.com/ubi8/ubi-minimal:latest
FROM $BASE_IMAGE
USER 1001
COPY vmware-vix-disklib-distrib /vmware-vix-disklib-distrib
RUN mkdir -p /opt
ENTRYPOINT ["cp", "-r", "/vmware-vix-disklib-distrib", "/opt"]
