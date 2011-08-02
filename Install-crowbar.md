After you have completed the [[Build Crowbar.ISO]] step, you are ready to install Crowbar!

1. Boot using the ISO and it will setup Ubuntu 10.10 and stage Crowbar for install
1. Log in as openstack/openstack
1. sudo su - root
1. cd /tftpboot/ubuntu_dvd/extra
1. ./install admin.openstack.org (or whatever FQDN you want your admin node to have).

The rest of Crowbar will then install.  Unless you change the networking defaults, you can access the Crowbar server:
+ Crowbar UI on http://192.168.124.10:3000.  (crowbar/crowbar)
+ Chef UI on http://192.168.124.10:4040.  (admin/password)
+ Nagios on http://192.168.124.10/nagios3.  (nagiosadmin/password)
+ Ganglia on http://192.168.124.10/ganglia.  (nagiosadmin/password)
