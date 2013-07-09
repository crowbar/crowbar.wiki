*Please note:* We are painfully aware that user documentation needs updating, restructuring, and some gaps filling.  This work has already started - we're currently in the process of moving any key documentation coupled to code from the wiki into [the source tree](https://github.com/crowbar/crowbar/tree/master/doc/).  However, any documentation which applies across all branches/releases *can* remain in the wiki (although in some cases it might make sense to move it to the source tree too).  See the [[Trello boards|Development]] for more information on current sprint work and backlogs.

## Overview

* [[Getting-Started-(Newbie-Guide)]] (sorry, this needs a LOT of work)
* [[Architecture]]
* [[Glossary]]
* [[Build-Crowbar.ISO]] or developer [[Dev-tool-build]]

## Basic Crowbar

* [Dell Crowbar Deployment Guide](https://github.com/crowbar/barclamp-crowbar/raw/release/mesa-1.6/master/crowbar_framework/public/crowbar_deployment_guide.pdf) (Site Prep, Network & Hardware Install, Crowbar Install, OpenStack Install)
* [Dell Crowbar User's Guide](https://github.com/crowbar/barclamp-crowbar/raw/release/mesa-1.6/master/crowbar_framework/public/crowbar_users_guide.pdf) (How to use Crowbar once it's installed)
* [Dell Cloudera Apache Hadoop Deployment Guide - 2.3 Release](https://github.com/crowbar/barclamp-clouderamanager/raw/release/hadoop-2.3/master/crowbar_framework/public/dell_cloudera_apache_hadoop_deployment_guide.pdf) (Site Prep, Network & Hardware Install, Crowbar Install, Cloudera Install)
* [Dell Cloudera Apache Hadoop User's Guide - 2.3 Release ](https://github.com/crowbar/barclamp-clouderamanager/raw/release/hadoop-2.3/master/crowbar_framework/public/dell_cloudera_apache_hadoop_users_guide.pdf) (How to use the Crowbar Hadoop barclamps)
* [Installing Crowbar]( https://github.com/crowbar/crowbar/wiki/Install-crowbar) (Just the very basics)
   * Installing and [[Running Crowbar in VirtualBox VMs]] 
   * Installing and [Running Crowbar in VMware VMs] ( https://github.com/crowbar/crowbar/wiki/Running-Crowbar-in-VMWare-VMs )
* ( **new**, still work in progress ) [Getting Started guide](https://github.com/crowbar/crowbar/blob/master/doc/gettingstarted.md)
* ( **new**, still work in progress ) [Deployment guide](https://github.com/crowbar/crowbar/blob/master/doc/deployguide.md)
* [[Videos]] (LOTS of great material here!)

## Crowbar's barclamps

* [Barclamp List] (https://github.com/crowbar/crowbar/wiki/Barclamp-List)

## Crowbar and Openstack

* [Crowbar Openstack user's guide (pdf)](https://github.com/crowbar/barclamp-openstack/blob/release/fred/master/crowbar_framework/public/openstack_users_guide.pdf)
* [RackSpace Openstack Reference Architecture](http://www.referencearchitecture.org/)
* [Crowbar-Openstack Networking Visio Diagram](https://github.com/crowbar/crowbar/wiki/Crowbar-Openstack-Networking-Visio)
* Nova
   * [knife-openstack for Crowbar installs](https://github.com/crowbar/crowbar/wiki/Crowbar-and-Knife-Openstack) (manage your OpenStack Nova nodes with Chef's awesome tool: "knife"
   * [[Nova Volume Tips]] - This is for OpenStack Essex in Crowbar (1.3 OpenStack/1.4 Crowbar)
* Swift
   * [Swift deployment tips](https://github.com/crowbar/crowbar/wiki/Swift--barclamp)