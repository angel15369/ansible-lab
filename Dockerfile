FROM ubuntu:22.04

# Evitar prompts interactivos
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar paquetes e instalar SSH y sudo
RUN apt update && apt install -y openssh-server sudo

# Crear usuario ansible con clave "ansible"
RUN useradd -m -s /bin/bash ansible && echo "ansible:ansible" | chpasswd

# Darle sudo sin contraseña
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Crear carpeta para el SSH server
RUN mkdir /var/run/sshd

# Permitir acceso SSH con contraseña (muy importante)
RUN sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
RUN sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Exponer puerto SSH
EXPOSE 22

# Iniciar SSH al arrancar
CMD ["/usr/sbin/sshd", "-D"]
