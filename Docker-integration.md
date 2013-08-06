Docker is the new hotness.

## Basic Goals

1.  Use Docker to host Crowbar 2.0 development environment
2.  Deploy Crowbar 2.0 to Docker

## Background

Docker is a very robust wrapper around LXC.  Importantly, it provides versioning.

### Windows users 

* Must run Docker VirtualBox - custom Ubuntu box available here, with Docker prereqs installed.
* VirtualBox will need to forward ports to Windows that are being forwarded out of Docker containers.

## Vagrant/VirtualBox/Docker box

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

### Test Crowbar Admin Deployment

### Test Crowbar Node Deployment

out of scope




