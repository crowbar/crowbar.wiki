The latest openSUSE 12.2 base ISO image of Crowbar 2 are currently published regulary to this 
[location](http://download.opensuse.org/repositories/systemsmanagement:/crowbar:/2.0:/staging/images/)

The image there always built from the most recent git checkouts. (depending on how busy the build.opensuse.org is, it can take quite some time from when the latest git sources are pushed to it until the prepared ISO is dropped of at the above location). For more details about how the systemsmanagement:crowbar:2.0:staging build service projects is fed from github you might want look [here](https://en.opensuse.org/OpenStack_and_Crowbar_development_process).

To install the ISO you'll need a VM (or real Hardware) that is able to access the internet via the 192.168.124.0/24 network. Currently the ISO uses a hardcoded IP (192.168.124.10) and hostname (crowbar-dev.crowbar.site).

When booting the ISO it will wipe the first harddisk in you test machine (asking for confirmation before doing that of course) and deploy the image on that disk. After that it boots into the image and ask for a few details (keyboard settings and root password currently). When done with that you can start the install script by logging in as root (with the just configured password):

`# /opt/dell/bin/install-crowbar-native.sh crowbar-dev.crowbar.site`

This will deploy all the barclamps, run the install actions and start a chef-client run to bring all the services up to allow clients to pxe boot the sledgehammer image. (currently this is still the "zombie provisioner mode" that does not need any interaction with the crowbar API)

Unfortunately the final chef-client run during the install process is currently still failing. A pull requests to fix that already exist:
https://github.com/crowbar/barclamp-provisioner/pull/107

From here you can e.g. update a barclamps to the latest git checkout for development. simply rsync the barclamp from you git checkout to the admin nod and  call:

`/opt/dell/bin/barclamp_install.rb /path/you/the/barclamp/source`

to deploy that barclamp (add --debug if you like to see what that does). There is the little expection here, that this won't really work for the crowbar barclamp. It will complain that it's missing the rcov gem, that is because even when running on ruby 1.9.x bundler wants the rcov gem to be present (not installed though).

Please direct any feedback and question you have regarding this image to the crowbar mailing list.
