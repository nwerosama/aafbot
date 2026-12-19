FROM ghcr.io/void-linux/void-glibc-busybox:latest@sha256:f41b38286fc733130752aa79c7c0bef784f306624ced9fdac662dc2de14d84ad
LABEL org.opencontainers.image.source="https://github.com/nwerosama/aafbot"
ENV RUST_LOG=debug
RUN xbps-install -Syu libgcc

WORKDIR /opt/bot
COPY target/release/aafbot .
COPY schemas/ schemas/

EXPOSE 9100/tcp
CMD [ "./aafbot" ]
