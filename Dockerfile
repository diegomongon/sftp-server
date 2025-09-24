FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Instala o OpenSSH
RUN apt-get update && apt-get install -y openssh-server && rm -rf /var/lib/apt/lists/*

# Cria grupo e usuário com UID/GID fixos
RUN groupadd -g 1001 sftpusers \
    && useradd -m -d /upload -s /sbin/nologin -u 1000 -g 1001 -G sftpusers testuser \
    && echo "testuser:password" | chpasswd

# Cria diretório chroot e subdiretório upload
RUN mkdir -p /sftp/testuser/upload \
    && mkdir -p /sftp/testuser/.ssh \
    && chown root:root /sftp/testuser \
    && chmod 755 /sftp/testuser \
    && chown -R 1000:1001 /sftp/testuser/upload \
    && chmod 755 /sftp/testuser/upload \
    && chmod 700 /sftp/testuser/.ssh

# Copia chave pública
COPY keys/authorized_keys /sftp/testuser/.ssh/authorized_keys
RUN chmod 600 /sftp/testuser/.ssh/authorized_keys \
    && chown 1000:1001 /sftp/testuser/.ssh/authorized_keys

# Config SSH
COPY sshd_config /etc/ssh/sshd_config

# Entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]

