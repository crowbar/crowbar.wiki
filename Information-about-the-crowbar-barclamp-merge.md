# Background

Right now, we have one git repo per barclamp (+ the crowbar repo). This makes sense if we consider each barclamp as some independent plugin for crowbar, but there's not much benefit for this.

Proposal would be to merge the repos in a smaller set:

- crowbar-core
- crowbar-openstack
- crowbar-ceph
- crowbar-ha
- crowbar-hyperv
- crowbar-hadoop

Benefits include the fact that refactoring will be easier, changes that cover several barclamps won't require tons of pull requests (like one for nova and one for neutron), smaller set of repos also means possibly more reviews from people (since they don't need to track tons of repos), and finally, it might encourage to improve the UX of Crowbar by creating a UI that doesn't consider each barclamp as something totally independent.

# Port your patches to the new repo's

At the beginning it is very easy to port your patches to the new repositorys. The folder structure is the same and the file patch should match in the most cases. Sometimes it can happen that small code parts don't match any longer but this is easy to rebase.

## Steps

1. fork and clone the new repo which is mentioned in the comment in your pull request
2. recreate your fork
3. recreate your branch
4. download the patch of your old pull request and apply it to your new branch (add `.patch` to the your pull request URL for downloading)
5. push and open a new pull request on the new repo
6. mention the old pull request in the new one

#Structure after merge

crowbar-hyperv:
- barclamp-hyperv-compute

crowbar-ceph:
- barclamp-ceph

crowbar-ha:
- barclamp-pacemaker

crowbar-core:
- barclamp-crowbar
- barclamp-deployer
- barclamp-dns
- barclamp-ipmi
- barclamp-logging
- barclamp-network
- barclamp-ntp
- barclamp-provisioner
- barclamp-updater
- barclamp-suse-manager-client
- barclamp-nfs_client
- barclamp-cisco-ucs

crowbar-openstack:  
- barclamp-database
- barclamp-glance
- barclamp-nova
- barclamp-swift
- barclamp-keystone
- barclamp-nova_dashboard
- barclamp-openstack
- barclamp-tempest
- barclamp-cinder
- barclamp-trove
- barclamp-ceilometer
- barclamp-rabbitmq
- barclamp-heat
- barclamp-neutron
- barclamp-manila

crowbar-hadoop:
- barclamp-hadoop
- barclamp-hive
- barclamp-pig
- barclamp-zookeeper
- barclamp-sqoop
- barclamp-ApacheHadoop
- barclamp-hadoop_infrastructure

nor merged:
- crowbar
- crowbar.github.com
- wsman
- barclamp-git (for tex and older)
- barclamp-nagios (not tested)
- barclamp-ganglia (not tested)
- barclamp-raid (not tested)
- barclamp-bios (not tested)