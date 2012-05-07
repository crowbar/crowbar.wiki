# Build the Crowbar ISO Instructions

If you are planning to be **CROWBAR DEVELOPER**, please follow the [[Dev Tool Build]] instructions! **It requires that you have a GitHub account.**

[[https://github.com/dellcloudedge/crowbar/blob/master/README.build]]

_Prereq: See [[Build Sledgehammer TAR]] and results into /.crowbar-build-cache_

Notes:

* Please CORRECT this page if you find errors!
* Ensure that you are running bash 4 or greater as your shell.
* build_crowbar.sh uses associative arrays, which bash got in version 4.
* lines below assume working from home directory
* Build as ROOT (otherwise, check the install script to see which commands require sudo rights)
* Build includes a component known as "sledgehammer" that is a CentOS based image for discovery. If the build finds a pre-created image in "../crowbar-sledgehammer/bin" directory, it uses it. If it's not found, build_sledgehammer.sh is invoked to build it (this requires a Centos ISO to be available).  This TFTPboot image does not change often. See [[Build Sledgehammer tar]] for details.
* Build process has been tested on Ubuntu 10.10, Ubuntu 11.04 and Ubuntu 12.04.

Build ISOs and Sledgehammer TARs are available on http://crowbar.zehicle.com if you don’t want to follow these steps then download the ISO.  We are updating the code daily, but Rob creates a new ISO less frequently, so don’t assume that you have that latest!

Note: these instructions are for Ubuntu-12.04, CentOS-5.7 & RHEL-5.7! The build machine should have enough memory (more than 360 MB, 2GB is ideal) otherwise it could fail during the build process.

## Build Crowbar (first build takes a while because components must be cached)

1. su -
1. apt-get install git build-essential debootstrap mkisofs binutils ruby rubygems curl
1. gem install json
1. git clone git://github.com/dellcloudedge/crowbar.git
1. cd ~/crowbar

`switch to appropriate release and branch (see below)`

1. ./dev build <OS> 
1. wait a bit...
1. ls *.iso


## Switching releases and branches.

For full details about the dev tool, check the README [[https://github.com/dellcloudedge/crowbar/blob/master/README.dev-and-workflow]]

First set your GitHub username and password (ignore errors about ulimit): ./dev setup

To see available releases: ./dev releases

To switch to a given release (e.g. essex-hack): ./dev switch essex-hack

To checkout out a particular branch for a specialized build (e.g, openstack-os-build): ./dev checkout openstack-os-build



## Variations
To build Hadoop on CentOS 5.7 complete the steps above making the following changes:

* Also install: apt-get install rpm
* Change branch: dev switch <release> and dev checkout &lt;branch&gt;
* Add Parameter: ./build_crowbar.sh centos-5.7 
* The CentOS & RHEL DVDs are larger (4 GB!) so you may need larger volumes (>20 GB) to build

### Prerequisites

To build Crowbar, you need an linux machine and access to the internet.  These videos show on how you can build using a Rackspace Cloud Server (http://youtu.be/FsOBaAiDgYs) or on a local VM (http://youtu.be/qvsfXPH5k5Q).   We build Crowbar inside our firewall on our PCs too.  No matter how you do it, Crowbar is full of fuzzily delicious cloud bits.

Of course, you still need to run the ISO to build a staged OS that can [[Install Crowbar]].

## Build Options that you can set via EXPORTS

Note: You can store these in a ~/.build-crowbar.conf for easier reuse!

Usage "export PARAM=VALUE"

* USE_PROXY : [0] no, 1 = yes
   * PROXY_HOST
   * PROXY_USER
* ALLOW_CACHE_UPDATE : [true], false
* CACHE_DIR : ["$HOME/.crowbar-build-cache"]
* ISO_LIBRARY : ["$CACHE_DIR/iso"]
* SLEDGEHAMMER_PXE_DIR : [""$CACHE_DIR/tftpboot"]
   * SLEDGEHAMMER_DIR : ["${CROWBAR_DIR}/../crowbar-sledgehammer"]
* ... there are more...