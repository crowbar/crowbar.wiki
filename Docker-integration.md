Docker is the new hotness.

## Background

Docker is a very robust wrapper around LXC.  Importantly, it provides versioning.

## Basic Goals

3.  Use Crowbar 1.x/2.0 to deploy apps to Docker containers by Nov 2013
2.  Deploy Crowbar 2.0 to Docker container
  1. Deploy crowbar 2.0 build packages
  1. Deploy chef 11 and postgresql
1.  Use Docker to host Crowbar 2.0 development environment
  1. PROBLEM: BUILDS: docker 0.6 CAN use mknod (to create loopbacks) or mount (mount ISOs)
  1. PROBLEM: SMOKETEST:  KVM CAN run in Docker, can smoke Nova.
  1. PROBLEM: SMOKETEST: CAN run Nova-Docker, because containers do nest.

## OpentStack Havana deployment by Nov.

* tell Nova to use docker integration
    * Install docker, have it running
    * install registry with glance configs with streaming to store
    * Stretch: on CB2.0

* Using Docker in addition to CI env - dockerizing it

### Resources

* DevStack docker deployment scripts
    * DevStack Docker plugin: https://github.com/openstack-dev/devstack/blob/master/lib/nova_plugins/hypervisor-docker#L56
    * https://github.com/openstack-dev/devstack/blob/master/tools/docker/install_docker.sh

* Upstream for nova-docker integration
    * https://github.com/dotcloud/openstack-docker
    * Note:
        * docker registry uses glance as datastore - docker registry is just a passthrough
            * By that logic, docker registry is HA by default. :)
        * nova docker client implemented in python for RESTful API.
        * nova docker client has network setup in 



### Windows users 

* Must run Docker VirtualBox - custom Ubuntu box available here, with Docker prereqs installed.
* VirtualBox will need to forward ports to Windows that are being forwarded out of Docker containers.

## Crowbar Admin Deployment

TBD

## Development Environment - Vagrant/VirtualBox/Docker box

* Kernel updated, AUFS available, and Docker setup in image.
* Vagrant creates $developer_user in Vagrant box
* $developer_user runs Docker containers

### Dockerfile

### Development
* pull crowbar repo
* ./dev setup $developer_user
* ./dev switch development/master

* install chef-11
* install postgresql

# Futures

## Linked Containers

* https://github.com/dotcloud/docker/pull/1907


# SUSE Docker Virtualbox Vagrant

```
"box_name": "opensuse12.3-chef",
"box_url": "https://googledrive.com/host/0B6uHJ6DBTZtFcmwyd0dPVVhKcUk/opensuse-12.3-chef.box",   
zypper addrepo -r http://download.opensuse.org/repositories/home:/flavio_castelli:/docker/openSUSE_12.3/

Problems booting:
 This time it didn't work at all... So I've spent all the day looking for solution. This two sources helped me a lot: Re-install Grub2 from DVD Rescue and openSUSE Help and Troubleshooting. Here you are the steps that helped me with my dualboot needs:

    Boot to Rescue System from the openSUSE installation DVD (login is root).
    Run fdisk -l to locate root partition (/dev/sda6 for me)
    Mount all that is needed (including partitions with other OSs so they will be scanned and included in GRUB configuration):
        mount /dev/sda6 /mnt 
        mount --bind /dev /mnt/dev 
        chroot /mnt 
        mount /proc 
        mount /sys 
        mount -a
    If the configuration file for GRUB is lost (like in my case):
        grub2-mkconfig -o /boot/grub2/grub.cfg
    Write GRUB2 configuration to disc:
        grub2-install /dev/sda
    Unmount and reboot:
        umount -a
        exit
        reboot

```

