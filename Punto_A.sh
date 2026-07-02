#!/bin/bash
sudo pvcreate /dev/sdb /dev/sdc
sudo vgcreate vg_datos /dev/sdb /dev/sdc
sudo lvcreate -L 10M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_multimedia vg_datos
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkdir -p /var/lib/docker/ /Multimedia/
sudo mount /dev/vg_datos/lv_docker /var/lib/docker/
sudo mount /dev/vg_datos/lv_multimedia /Multimedia/
sudo mkswap /dev/sdb1 && sudo swapon /dev/sdb1
sudo systemctl restart docker
