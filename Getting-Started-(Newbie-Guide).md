If you are new to Crowbar, please take a minute to add to this page as you discover things!

If you're using Rob's already compiled ISO images - http://crowbar.zehicle.com/ then openstack[####].iso contains the OpenStack options.  crowbar[####].iso is only a base install of CrowBar.

There are various sources of information on which order to install the OpenStack components.

* MySQL
* Keystone
* Nova Dashboard
* Glance
* Nova

Seems to work. [Someone who knows more than I should confirm this].  There is also a need for MySQL client on some nodes.  http://kb.dtosolutions.com/wiki/Deploying_a_small_OpenStack_test_environment_using_Crowbar

Barclamps can sometimes fail to apply. It seems a glitch and just repeating the process often works.

Locations for various logs/setup files:
* /var/log/install.log Log containing the script output from installing crowbar-admin node.
* /opt/dell/crowbar_framework/barclamps Contains the package .yml and .json files
* /opt/dell/chef/data_bags/crowbar Contains the .json and .schema files with settings from the UI input page esp. bc-template-network.json
* /var/log/nodes Shows installation of the nodes.
* /var/log/chef/server.log The chef server log. Useful to ensure that it is running correctly

The knife command is your friend.

* knife ssh "node:*" date     will give you the current time on all nodes
* knife ssh "node:d*" uptime    Will give you the uptime on all nodes whose names start with d
 

Wiki Pages for Newbies:

* [[Glossary]]

External Wiki Pages for Newbies

* [Understanding Flat Network](http://wiki.openstack.org/UnderstandingFlatNetworking)
* [Dell Getting Started White Paper](http://content.dell.com/us/en/corp/d/corporate~corp-comm~en/Documents~CloudTrainingInABox_Final.pdf.aspx)