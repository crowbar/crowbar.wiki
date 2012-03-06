The Crowbar Dev Tool is a git overlay that helps manage Crowbar releases, barclamp integration, and gated checkins to the Crowbar source base.  

If you are planning to write code for Crowbar core or develop a barclamp, we highly recommend you follow the following steps to create your build server.  If you are NOT planning to edit Crowbar then follow the read-only [[Build-Crowbar.ISO]] instructions.

**As of 3/6, THESE ARE UNDER DEVELOPMENT!! PLEASE VERIFY AND UPDATE**

Pre-requisites:

* A 40GB Ubuntu 11.10 server (VM ok) is recommended for this process!  
* The sledgehammer.tar in the "../crowbar-sledgehammer/bin" directory. This TFTPboot image does not change often and is not part of the normal build steps. See [[Build Sledgehammer tar]] for details.

### Steps:

1. make sure that your build server's public key is registered with your Github account
1. sudo apt-get update
1. sudo apt-get git ruby rubygems1.8 curl build-essential debootstrap mkisofs binutils
1. gem install json
1. git clone git@github.com:dellcloudedge/crowbar.git
1. in the ~/crowbar directory
   1. ./dev setup
      1. You can ignore warnings: "ulimit: open files: cannot modify limit: Invalid argument"
   1. optional, if this is a new system, set your user information as directed 
      1. git config --global user.name "Your Name"
      1. git config --global user.email you@example.com
   1. ./dev fetch
   1. ./dev switch [release name such as "essex-hack", default is "development"]
   1. ./dev checkout [branch such as "master", default is "master"]
   1. ./dev build --os ubuntu-12.04
      1. you can add --release development --branch master if you did not switch or checkout