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
3.  Use Crowbar 1.x/2.0 to deploy apps to Docker containers

### OpentStack Havana deployment by Nov.
* tell Nova to use docker integration
* Install docker, have it running
* install registry with glance configs with streaming to store
* Stretch: on CB2.0

* Using Docker in addition to CI env - dockerizing it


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



What's the state of:
* Nova Docker integration - launching instances, basic networking, etc.
* Glance Docker integration - base images and instances
* Neutron Docker integration - setting up and managing  networking on
the host and images.
* Storage story?  Cinder?
* Who else is hacking what where?

Crowbarizing:
Creating/updating crowbar 1.x Chef recipes
* Nova: Ensuring right kernel versions and Docker bits installed
* Neutron: Registering docker service across machines?
* Initial Glance setup and ongoing coordination between
instances/images/glance repo (if this is the right place for it)
* What else needs doing?

Neurtron:
eth bridge on host - v-eth within container maps to it 
can take raw interface and mount it inside container

Cinder:



