For more information, please consult the [[Crowbar Deployment Guide|https://github.com/dellcloudedge/barclamp-crowbar/raw/master/crowbar_framework/public/crowbar_deployment_guide.pdf]].

If you wish to [[change the default IP address|Changingdefaultipaddress]] for crowbar [[see here first|Changingdefaultipaddress]].

After you have completed the [[Build Crowbar.ISO]] step, you are ready to install Crowbar!

1. Optional: Burn the ISO to a DVD (you can get them from http://crowbar.zehicle.com)
1. Boot using the ISO or physical DVD and it will setup Ubuntu 10.10 and stage Crowbar for install
1. Log in as {{{crowbar/crowbar}}}  (for v1 and pre 9/1/11 ISOs, the auth is {{{openstack/openstack}}})
1. {{{sudo -i}}}
1. Go to the install directory
   1. On Ubuntu {{{cd /tftpboot/ubuntu_dvd/extra}}}
   1. On RHEL or Centos {{{cd /tftpboot/redhat_dvd/extra}}}
1. {{{./install admin.crowbar.org}}} (or whatever FQDN you want your admin node to have).

The rest of Crowbar will then install.  Unless you change the networking defaults, you can access the Crowbar server:
* Crowbar UI on http://192.168.124.10:3000.  (crowbar/crowbar)
* Chef UI on http://192.168.124.10:4040.  (admin/password)
* Nagios on http://192.168.124.10/nagios3.  (nagiosadmin/password)
* Ganglia on http://192.168.124.10/ganglia.  (nagiosadmin/password)