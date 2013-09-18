Docker is the new hotness.

## Background

Docker is a very robust wrapper around LXC.  Importantly, it provides versioning.

## Basic Goals

1.  Use Docker to host Crowbar 2.0 development environment
  1. PROBLEM: BUILDS: cannot use mknod (to create loopbacks) or mount (mount ISOs)
  1. PROBLEM: SMOKETEST:  KVM cannot run in Docker, can't smoke Nova.
    1. PROBLEM: SMOKETEST: Cannot run Nova-Docker, because containers do not nest.
2.  Deploy Crowbar 2.0 to Docker container
  1. Deploy crowbar 2.0 build packages
  1. Deploy chef 11 and postgresql
3.  Use Crowbar 2.0 to deploy apps to Docker containers

### Windows users 

* Must run Docker VirtualBox - custom Ubuntu box available here, with Docker prereqs installed.
* VirtualBox will need to forward ports to Windows that are being forwarded out of Docker containers.

## Development Environment - Vagrant/VirtualBox/Docker box

* Kernel updated, AUFS available, and Docker setup in image.
* Vagrant creates $developer_user in Vagrant box
* $developer_user runs Docker containers

## Dockerfile

### Development
* pull crowbar repo
* ./dev setup $developer_user
* ./dev switch development/master

* install chef-11
* install postgresql

***

# Hacking Crowbar

## Crowbar Admin Deployment

***

## Crowbar Node Deployment

#### All deployments:
* OS will require
    * Linux kernel 3.8
    * Docker bits (golang)

#### Barclamps:
* Upstream Product:
* Barclamp
    * Ruby
    * Recipes


_Nova_

_Swift_

_Cinder_

_Neutron_


