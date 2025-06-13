FROM ubuntu:22.04

COPY install_ssh_with_banner.sh /install.sh
COPY banner.py /etc/update-motd.d/99-banner
RUN bash /install.sh

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
