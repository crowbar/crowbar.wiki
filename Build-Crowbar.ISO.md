
Prereq: See [[Build Sledgehammer TAR]] and results into /.crowbar-build-cache

Build as ROOT (otherwise, check the install script to see which commands require sudo rights)
1. cd ~
1. git clone git://github.com/dellcloudedge/crowbar.git
1. apt-get update
1. apt-get install build-essential mkisofs debootstrap
1. crowbar/build_crowbar.sh
   1. kicks off a long download to create the cache (first time only!)
   1. look in the home directory for the openstack-dev.iso

Of course, you still need to run the ISO to build a staged OS that can [[Install Crowbar]].