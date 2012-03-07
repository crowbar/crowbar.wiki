The Crowbar Dev Tool is a git overlay that helps manage Crowbar releases, barclamp integration, and gated checkins to the Crowbar source base.  

If you are planning to write code for Crowbar core or develop a barclamp, we highly recommend you follow the following steps to create your build server.  If you are NOT planning to edit Crowbar then follow the read-only [[Build-Crowbar.ISO]] instructions.

**As of 3/6, THESE ARE UNDER DEVELOPMENT!! PLEASE VERIFY AND UPDATE**

Pre-requisites:

* A 40GB Ubuntu 11.10 server (VM ok) is recommended for this process!  
* The sledgehammer.tar in the "../crowbar-sledgehammer/bin" directory. This TFTPboot image does not change often and is not part of the normal build steps. See [[Build Sledgehammer tar]] for details.
* It is important to use the dev tool for managing branches & releases because it:
   * takes care of synchronization with all the barclamp submodules
   * builds nested tags with the release information

### Build Steps:

1. make sure that your build server's public key is registered with your Github account
1. sudo apt-get update
1. sudo apt-get install git ruby rubygems1.8 curl build-essential debootstrap mkisofs binutils
1. gem install json
1. git clone git@github.com:dellcloudedge/crowbar.git
1. in the ~/crowbar directory
   1. ./dev setup
      1. You can ignore warnings: "ulimit: open files: cannot modify limit: Invalid argument"
   1. optional, if this is a new system, set your user information as directed 
      1. git config --global user.name "Your Name"
      1. git config --global user.email you@example.com
   1. ./dev fetch
   1. ./dev switch essex-hack
      1. you can see all the releases with ./dev releases
      1. default is development
   1. ./dev checkout openstack-os-build
      1. you can see all the branches with git branch -a
      1. default is master
      1. different branches represent different "distros" which combine different sets of barclamps (e.g. openstack, hadoop)
   1.  populate your build cache. There are a few methods, depending on conditions. See sections below.
   1. ln -s  /usr/share/debootstrap/scripts/gutsy  /usr/share/debootstrap/scripts/precise
      1. This is required only if: You're building for 12.04 on a 11.04 or 11.10 machine, since those versions don't know how to build Precise
   1. sed -ie "s/%admin ALL=(ALL) ALL/%admin ALL=(ALL) NOPASSWD: ALL/g" /etc/sudoers
      1. this will allow passwordless sudo for users in the admin group. The build process performs some high level kung-foo, some of which requires root access. if running as non-root, you'll be prompted for password unless you setup Passwordless SUDO permissions for your user. Alternatively run the build as root.
   1. ./dev build --os ubuntu-12.04
      1. you can add --release development --branch master if you did not switch or checkout

### Building Barclamp TARs only

If you only want barclamps for import (Utils\Import) then you should use the "--no-iso" flag with the build command.  Note that you must still provide an operating system!

You can find the tars in ~/.crowbar-build-cache/ubuntu-12.04/build/dell/barclamps where the OS will match the one that you choose to target.

### Coding Steps

We recommend you consult the ./dev command line help

1. ./dev backup
   1. makes a copy into your personal forks (if you did not have any, you do now!)
1. ./dev sync
1. commit your code
   1. git add
   1. git commit
1. ./dev is_clean
1. ./dev pull-requests-prep
   1. it will give you instructions on next steps to automatically submit a push request on ALL impacted barclamps


### Build your cache
A Crowbar build contains the packages (e.g. deb,rpm,gem etc) that will be used to install your cloud. To avoid having to download the Internet on every build, the Crowbar build system maintains a local cache in ~/.crowbar-build-cache by default.
Additionally, Crowbar utilizes a customized LiveCD image, SledgeHammer. You can build that too (sources on github), but it changes very infrequently - so you're better of snatching it from somewhere.

#### From (mostly) scratch
   1. get Sledgehammer
      1. mkdir ~/.crowbar-build-cache
      1. cd ~/.crowbar-build-cache
      1. wget http://crowbar.zehicle.com/sledgehammer-tftpboot.tar.gz
      1. tar -xzvf sledgehammer-tftpboot.tar.gz
   1. build. The build process will pull down what it needs from public repos.

Note - this will include the install ISO for the target operating system

#### Hackfest Face-2-Face

So we don't saturate local internet links, we will have handy USB keys and other media with pre-generated caches and ISO images - So if you haven't had a chance to download the Internet to your local laptop, no worries.


