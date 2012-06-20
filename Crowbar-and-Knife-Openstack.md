**Of course** it doesn't work out of the box with Crowbar's Ubuntu - needs an access list to get libxslt-dev

`deb http://us.archive.ubuntu.com/ubuntu/ precise main restricted universe multiverse`

`apt-get update`

`apt-get install libxslt-dev`

`gem install knife-openstack`

OK!

Now make sure knife works:

<pre>
root@admin:/etc/apt# knife node list
  admin.crowbar.org
  d08-00-27-49-11-e3.crowbar.org
  d08-00-27-c7-e9-f4.crowbar.org
  d08-00-27-f3-ab-32.crowbar.org
</pre>
Looks good.  Hate then names.  I wish Crowbar would shove the node names down the throat of Chef.

fog is old.  gotta update it:

<pre>
gem outdated
"yipes, lots of outdated gems"
root@admin:~/.chef# gem update fog
Updating installed gems
Updating fog
Fetching: excon-0.13.4.gem (100%)
Fetching: net-scp-1.0.4.gem (100%)
Fetching: fog-1.3.1.gem (100%)
Successfully installed excon-0.13.4
Successfully installed net-scp-1.0.4
Successfully installed fog-1.3.1
Gems updated: excon, net-scp, fog
root@admin:~/.chef# 
</pre>

Setup your keystone command line environment for getting  API keys and endpoints from keystone.

<pre>
crowbar@d08-00-27-c7-e9-f4:~$ cat .openstack 
export OS_USERNAME=admin
export OS_PASSWORD=crowbar
export OS_TENANT_NAME=openstack
export OS_AUTH_URL=http://192.168.124.81:5000/v2.0
export KEYSTONE_VERSION=2.0

export SERVICE_ENDPOINT=http://192.168.124.81:35357/v2.0

export SERVICE_TOKEN=980239800212
</pre>

Get the crowbar user's id:

<pre>
crowbar@d08-00-27-c7-e9-f4:~$ keystone user-list
+----------------------------------+---------+---------------------------+---------+
|                id                | enabled |           email           |   name  |
+----------------------------------+---------+---------------------------+---------+
| 34177f436e994d7196f6509426def1e7 | True    |                           | nova    |
| 4eb83d126bd5496fb33619d8f40bf2df | True    |                           | admin   |
| 6a6f15a0f97e42cdb81fd1a1a63d5e6f | True    | crowbar@admin.crowbar.org | crowbar |
| c9d0dbd6d018427ab0d97d56f9183c21 | True    |                           | glance  |
+----------------------------------+---------+---------------------------+---------+
</pre>

Get the crowbar user's EC2 API keys - we'll use him to launch VMs in OpenStack:

<pre>

crowbar@d08-00-27-c7-e9-f4:~$ keystone ec2-credentials-list --user 6a6f15a0f97e42cdb81fd1a1a63d5e6f
+-----------+----------------------------------+----------------------------------+
|   tenant  |              access              |              secret              |
+-----------+----------------------------------+----------------------------------+
| openstack | 618709daa35849ff838c80f3bb44db9e | ebe7bbd2e83b44f88f1816f90646d27f |
+-----------+----------------------------------+----------------------------------+
</pre>

Now you have to decide which user and host you want to run the knife openstack commands from.  I suggest using the crowbar user on any node.  If you use the root user on the Crowbar Admin box, his .chef/knife.rb file will be overwritten by chef-client.

Back on the crowbar admin node, where the root user already has knife keys all setup:

/root/.chef/knife.rb

