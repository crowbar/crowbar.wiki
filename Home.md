## What is Crowbar?

Crowbar is a platform for server provisioning and deployment from bare metal. It provides server discovery, firmware upgrades, and operating system installation using PXE Boot. It deploys applications on top of functioning operating systems using chef. 

[[release notes]] & [[license]]

## News & Events

Crowbar is currently undergoing a refactoring effort on trunk.  The stable branch is "Fred"

* Activity
   * [[In The News]] Page Added!  Please help us maintain
   * [[Crowbar 2.0]] Refactor - Community Collaboration info and Crowbar 2.0 background and design
   * Preparing minor updates to Fred (called Betty & Wilma)

## Community Support

* [Crowbar Mailing List](https://lists.us.dell.com/mailman/listinfo/crowbar)
* [Community Events and Meetings Calendar](https://www.google.com/calendar/embed?src=artbef8h9746o09febiq98684k@group.calendar.google.com) and [ICS feed](https://www.google.com/calendar/ical/artbef8h9746o09febiq98684k%40group.calendar.google.com/public/basic.ics)
* irc.freenode.net #crowbar ([logs available here](http://crowbar.newgoliath.com/irc/#home))
* Don't be shy to contact your Dell representative and ask about Crowbar!
* Trello boards for: [current sprint](https://trello.com/b/dJeebwwf) and [backlog](https://trello.com/b/dSNKQk7N)

## Downloads

* [Rob Hirschfeld's Builds](http://crowbar.zehicle.com)
* [Torrents of Rob's Builds](http://crowbar.newgoliath.com/torrent/)

## Documentation

### Overview

* [[Roadmap]] (and [[Release-notes]])
* [Rob Hirschfeld's Blog](http://robhirschfeld.com/crowbar) 

### Basic Crowbar


* [Dell Crowbar Deployment Guide](https://github.com/dellcloudedge/barclamp-crowbar/blob/release/fred/master/crowbar_framework/public/crowbar_deployment_guide.pdf?raw=true) (Site Prep, Network & Hardware Install, Crowbar Install, OpenStack Install)
* [Dell Crowbar User's Guide](https://github.com/dellcloudedge/barclamp-crowbar/raw/master/crowbar_framework/public/crowbar_users_guide.pdf) (How to use Crowbar once it's installed)
* [Dell Cloudera Apache Hadoop Deployment Guide - Fred, 2.0](https://github.com/dellcloudedge/barclamp-clouderamanager/raw/master/crowbar_framework/public/dell_cloudera_apache_hadoop_deployment_guide.pdf) (Site Prep, Network & Hardware Install, Crowbar Install, Cloudera Install)
* [Dell Cloudera Apache Hadoop User's Guide - Fred, 2.0](https://github.com/dellcloudedge/barclamp-clouderamanager/raw/master/crowbar_framework/public/dell_cloudera_apache_hadoop_users_guide.pdf) (How to use the Crowbar Hadoop barclamps)
* [Installing Crowbar]( https://github.com/dellcloudedge/crowbar/wiki/Install-crowbar) (Just the very basics)
   * Installing and [[Running Crowbar in VirtualBox VMs]] 
   * Installing and [Running Crowbar in VMware VMs] ( https://github.com/dellcloudedge/crowbar/wiki/Running-Crowbar-in-VMWare-VMs ) 
* [[Videos]] (LOTS of great material here!)
* [[Getting-Started-(Newbie-Guide)]] (needs work)

### Crowbar's Barclamps

* [Barclamp List] (https://github.com/dellcloudedge/crowbar/wiki/Barclamp-List)

###  Crowbar and Openstack

* [RackSpace Openstack Reference Architecture](http://www.referencearchitecture.org/)
* [Crowbar-Openstack Networking Visio Diagram](https://github.com/dellcloudedge/crowbar/wiki/Crowbar-Openstack-Networking-Visio)
* Nova
   * [knife-openstack for Crowbar installs](https://github.com/dellcloudedge/crowbar/wiki/Crowbar-and-Knife-Openstack) (manage your OpenStack Nova nodes with Chef's awesome tool: "knife"
   * [[Nova Volume Tips]] - This is for OpenStack Essex in Crowbar (1.3 OpenStack/1.4 Crowbar)
* Swift
   * [Swift deployment tips](https://github.com/dellcloudedge/crowbar/wiki/Swift--barclamp)



## Development

* [[How to contribute]]
* [[Crowbar Tree/Branch Structure]]
* [Automating workflow with the ./dev tool](https://github.com/dellcloudedge/crowbar/blob/master/README.dev-and-workflow) *Great guide!*
* [Developing and Building Crowbar](https://github.com/dellcloudedge/crowbar/wiki/Dev-tool-build) *Good Stuff!* 
* [Building Crowbar for Deployment](https://github.com/dellcloudedge/crowbar/wiki/Build-Crowbar.ISO) *Another Great Guide!*
* [[Automated Testing]]
* [[Continuous Integration]] (CI)
* [[Coding style guidelines]]
* [[Tips and Tricks]]
* [[Barclamp: create & install steps]].  (only works on Crowbar 1.1 builds!)
* [[Packaging Barclamps]]
* [[Upgrade Notes]]
* [[admin_deploy.sh]] Script to deploy ISOs on VirtualBox quickly.
* [[admin_setup.sh]] 

## Troubleshooting


## License

The code and documentation is distributed under the Apache 2 license ([[http://www.apache.org/licenses/LICENSE-2.0.html]]).  Contributions back to the source are encouraged.  

See what's included: [[Licenses-for-Components]] (this is moving the the new documentation system)

## History

Crowbar was developed by the Dell CloudEdge Solutions Team ([[http://dell.com/openstack]]) as a OpenStack installer ([[http://OpenStack.org]]) but has evolved as a much broader function tool.  It is a wrapper and orchestrator for Opscode Chef Server ([[http://opscode.com]])

We are working to make this wiki complete, please feel free to update content.