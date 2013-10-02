Crowbar can be used to deploy the Cloudera Distribution for Hadoop (CDH) and Cloudera Manager.  The current version is 2.3. 

The deployment is based on CDH 4.3 and Cloudera Enterprise 4.5.3, including Cloudera Real Time Query (Impala). The target operating system is CentOS 6.4 or RedHat Enterprise Linux 6.4.

## Documentation

The Hadoop builds work the same way as other Crowbar builds, and have the same [[user documentation]]. 
The Hadoop specific documentation is in two guides:
 - [Dell Cloudera Apache Hadoop Users Guide](http://github.com/crowbar/barclamp-clouderamanager/blob/release/hadoop-2.3/master/crowbar_framework/public/dell_cloudera_apache_hadoop_users_guide.pdf)
 - [Dell Cloudera Apache Hadoop Deployment Guide](http://github.com/crowbar/barclamp-clouderamanager/blob/release/hadoop-2.3/master/crowbar_framework/public/dell_cloudera_apache_hadoop_deployment_guide.pdf)

## Barclamps

The Hadoop builds use the same core Barclamps as other builds, such as the provisioner, logging, network, ntp, etc. The main Hadoop barclamp is the Cloudera Manager barclamp.  When the Cloudera Manager barclamp is deployed, it installs Cloudera Manager on one node, typically the edge node in the cluster.  Cloudera Manager is then used to deploy the remaining Hadoop components.  The Cloudera Manager barclamp supports an 'automatic' deployment mode, where the role assignments from Crowbar are used to create a fully functioning Haoop Install without user intervention. The 'automatic' deployment mode can also apply your Cloudera license.  

## Branches

The current branch is release/hadoop-2.3/master

## Build Instructions

Hadoop builds follow the same flow as OpenStack builds, using the `dev` tool, so the 
[build](https://github.com/crowbar/crowbar/wiki/Build-Crowbar.ISO) and [development](https://github.com/crowbar/crowbar/wiki/Dev-tool-build) documentation applies.

After checking out the crowbar repository, the summary of the steps is:
 - ./dev switch hadoop-2.3
 - ./dev checkout cloudera-os-build
 - ./dev fetch
 - ./dev sync
 - ./dev build --release hadoop-2.3 --branch cloudera-os-build --update-cache --os redhat-6.4 (for RHEL)
 - ./dev build --release hadoop-2.3 --branch cloudera-os-build --update-cache --os centos-6.4 (for CentOS)

The complete Hadoop ISO's are approximately 4Gb.  You will also have to stage the RedHat or CentOS DVD images in advance, which will take another 3-6 Gb.

