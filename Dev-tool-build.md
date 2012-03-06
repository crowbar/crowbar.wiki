The Crowbar Dev Tool is a git overlay that helps manage Crowbar releases, barclamp integration, and gated checkins to the Crowbar source base.  

If you are planning to write code for Crowbar core or develop a barclamp, we highly recommend you follow the following steps to create your build server.

As of 3/6, THESE ARE UNDER DEVELOPMENT!! PLEASE VERIFY AND UPDATE

A 40GB Ubuntu 11.10 server (VM ok) is recommended for this process!  

### Steps:

1. make sure that your build server's public key is registered with your Github account
1. sudo apt-get update
1. sudo apt-get git rubygems1.8 curl
1. gem install json
1. git clone git@github.com:dellcloudedge/crowbar.git
1. in the ~/crowbar directory
   1. ./dev setup
   1. if this is a new system, set your user information as directed 
      1. git config --global user.name "Your Name"
      1. git config --global user.email you@example.com
   1. ./dev fetch
   1. ./dev switch [release name, likely "development"]
   1. ./dev checkout [branch, likely "master"]
   1. ./dev build --release development --branch master --os ubuntu-11.10