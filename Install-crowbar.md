For more information, please consult the [[Crowbar Deployment Guide|https://github.com/crowbar/barclamp-crowbar/raw/master/crowbar_framework/public/crowbar_deployment_guide.pdf]].

If you wish to [change the default IP address](https://github.com/crowbar/crowbar/wiki/Changing-default-ip-address) for crowbar [see here first](https://github.com/crowbar/crowbar/wiki/Changing-default-ip-address).

After you have completed the [[Build Crowbar.ISO]] step, you are ready to install Crowbar!

1. Optional: Burn the ISO to a DVD (you can get them from http://crowbar.zehicle.com)
1. Minimum system requirements: 8gb RAM and 20gb HDD. 1 NIC
1. Boot using the ISO or physical DVD and it will setup Ubuntu 12.04 or CentOS and stage Crowbar for install
1. Log in as `crowbar/crowbar`  (for v1 and pre 9/1/11 ISOs, the auth is `openstack/openstack`)
1. `sudo -i`
1. Optional: Change the timezone to your local timezone (some find it confusing):

<pre>
$ echo "US/Eastern" | sudo tee /etc/timezone
US/Eastern
$ dpkg-reconfigure --frontend noninteractive tzdata
Current default time zone: 'America/New_York'
Local time is now:      Thu Jul 19 17:17:30 EDT 2012.
Universal Time is now:  Thu Jul 19 21:17:30 UTC 2012.
</pre>

1. Make sure the date/time is synchronized `date MMDDHHMM`
1. If you want to change the default IP ranges (192.168.124.x) or VLANs (100, 300, 500, etc), read [Change default IP address](https://github.com/crowbar/crowbar/wiki/Changing-default-ip-address)
   1. For a VMware installation of OpenStack, we recommend using FOUR host-only networks and turn off VLANs in the network.json file
   1. For installation on physical equipment, please review the network.json file and ensure that you are matching the network VLAN maps
1. Go to the install directory
   1. On Ubuntu `cd /tftpboot/ubuntu_dvd/extra`
   1. On RHEL or Centos `cd /tftpboot/redhat_dvd/extra`
1. `./install admin.crowbar.org` (or whatever FQDN you want your admin node to have).

The rest of Crowbar will then install.  Unless you change the networking defaults, you can access the Crowbar server:
* Crowbar UI on http://192.168.124.10:3000.  (crowbar/crowbar)
* Chef UI on http://192.168.124.10:4040.  (admin/password)
* Nagios on http://192.168.124.10/nagios3.  (nagiosadmin/password)
* Ganglia on http://192.168.124.10/ganglia.  (nagiosadmin/password)
   
[[Trouble Shooting]]