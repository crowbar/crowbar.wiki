# What's here

This page contains more detailed instructions for working around various issues

## 626 - Long names cause search confusion

This is manifested as recipe failures to locate cluster members, and caused by too much data in index inside chef.
Two options:
1. use short domain names - the simple case
1. increase the index field size (see below)

To increase max field size (all on the admin node)
*  edit 
   ** on ubuntu: /var/lib/chef/solr/conf/solrconfig.xml
 
   ** on redhat: /var/chef/solr/conf/solrconfig.xml
* find the field maxFieldLength and change the value to 200000
* repeat for both occurances
* restart chef-solr. On mesa 1.2 issue: bluepill chef-server restart chef-solr
* rebuild the index by issuing the following: knife index rebuild

## 635 - rabbitmq is restarted

Update the rabbitmq cookbook in /opt/dell/chef/cookbooks/rabbitmq/providers/user.rb with the changes here:
https://github.com/dellcloudedge/barclamp-crowbar/commit/ff0e1a2905bc85d7022aefacec44cbc6dee210a9

execute (as root):
knife cookbook upload rabbitmq -o /opt/dell/chef/cookbooks/






