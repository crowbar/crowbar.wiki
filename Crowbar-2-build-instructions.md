# Steps to get Crowbar 2 Edge

These are VERY early notes!  Please update and be patient.

Note: We are working on branch `release/development/master`

1. Build a Ubuntu 12.04 environment
1 `sudo -i`
1. `apt-get update`
1. `apt-get install curl git-core ruby ssh`
1. read https://github.com/galthaus/railsready
   1. `wget --no-check-certificate -O crowbar.sh https://raw.github.com/galthaus/railsready/master/crowbar.sh && bash crowbar.sh'
   1. verify: `rvm list` and `gem list`
   1. if rails is not in the gem list, `gem install rails`
1. get the code
   1. `git clone https://github.com/dellcloudedge/barclamp-crowbar.git`
   1. `mkdir /opt/dell`
   1. `mv barclamp-crowbar /opt/dell`
   1. `cd /opt/dell/barclamp-crowbar`
   1. `git checkout release/rails3anddb/master`
   1.  `cd /crowbar_framework`
   1. `bundle`
1. setup offline mode (or configure a chef server)
   1. copy over cache into db (you need to supply the cache dump from an existing Crowbar Utils..Export)
   1. `vi config/config/environments/development.rb`
   1. change CHEF_ONLINE to be `CHEF_ONLINE = false #File.exist? CHEF_CLIENT_KEY`
   1. change OFFLINE_FILES_DIR to match where you copied the cache files 
1. prep environment
   1. `cd config`
   1. `cp catalog.yml.example catalog.yml`
1. run the code
   1. `script/rails server`
   1. open http://[your server ip]:3000/ in a friendly browser (hint, IE is not friendly)


