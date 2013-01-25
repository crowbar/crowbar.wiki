## What is Crowbar?

Crowbar was originally developed by the [Dell CloudEdge Solutions Team](http://dell.com/cloud) as an [OpenStack](http://OpenStack.org) installer, but has since evolved to be an open-source general purpose tool. It is a platform for server provisioning and deployment from bare metal, providing server discovery, firmware upgrades, and operating system installation using [PXE Boot](http://en.wikipedia.org/wiki/Preboot_Execution_Environment). It can also deploy applications on top of functioning operating systems with [Chef](http://www.opscode.com/chef/).

We are working to make this wiki complete, please help us out by updating the content!

## News & Events

Crowbar is currently undergoing a refactoring effort on trunk. The stable branch is "Fred"

* Activity
   * [[In The News]] Page Added!  Please help us maintain
   * [[Crowbar 2.0]] Refactor - Community Collaboration info and Crowbar 2.0 background and design
   * Preparing minor updates to Fred (called Betty & Wilma)
* [Rob Hirschfeld's Blog](http://robhirschfeld.com/crowbar)

## Community Support

* [Crowbar Mailing List](https://lists.us.dell.com/mailman/listinfo/crowbar)
* [Community Events and Meetings Calendar](https://www.google.com/calendar/embed?src=artbef8h9746o09febiq98684k@group.calendar.google.com) (shown in Central Time) and [ICS feed](https://www.google.com/calendar/ical/artbef8h9746o09febiq98684k%40group.calendar.google.com/public/basic.ics) (add this to your google calendar to get event times in your timezone)
* irc.freenode.net #crowbar ([logs available here](http://crowbar.newgoliath.com/irc/#home))
* Direct link to IRC webchat http://webchat.freenode.net/?channels=crowbar
* Don't be shy to contact your Dell representative and ask about Crowbar!
* Trello boards for: [current sprint](https://trello.com/b/dJeebwwf) and [backlog](https://trello.com/b/dSNKQk7N)

## Downloads

* [Rob Hirschfeld's Builds](http://crowbar.zehicle.com)
* [Torrents of Rob's Builds](http://crowbar.newgoliath.com/torrent/)

## Documentation

### Overview

* [[Getting-Started-(Newbie-Guide)]] (needs work)
* [[Glossary]]
* [[Build-Crowbar.ISO]] or developer [[Dev-tool-build]]

### Basic Crowbar

* [Dell Crowbar Deployment Guide](https://github.com/crowbar/barclamp-crowbar/blob/release/fred/master/crowbar_framework/public/crowbar_deployment_guide.pdf?raw=true) (Site Prep, Network & Hardware Install, Crowbar Install, OpenStack Install)
* [Dell Crowbar User's Guide](https://github.com/crowbar/barclamp-crowbar/raw/master/crowbar_framework/public/crowbar_users_guide.pdf) (How to use Crowbar once it's installed)
* [Dell Cloudera Apache Hadoop Deployment Guide - Fred, 2.0](https://github.com/crowbar/barclamp-clouderamanager/raw/master/crowbar_framework/public/dell_cloudera_apache_hadoop_deployment_guide.pdf) (Site Prep, Network & Hardware Install, Crowbar Install, Cloudera Install)
* [Dell Cloudera Apache Hadoop User's Guide - Fred, 2.0](https://github.com/crowbar/barclamp-clouderamanager/raw/master/crowbar_framework/public/dell_cloudera_apache_hadoop_users_guide.pdf) (How to use the Crowbar Hadoop barclamps)
* [Installing Crowbar]( https://github.com/crowbar/crowbar/wiki/Install-crowbar) (Just the very basics)
   * Installing and [[Running Crowbar in VirtualBox VMs]] 
   * Installing and [Running Crowbar in VMware VMs] ( https://github.com/crowbar/crowbar/wiki/Running-Crowbar-in-VMWare-VMs ) 
* [[Videos]] (LOTS of great material here!)

### Crowbar's Barclamps

* [Barclamp List] (https://github.com/crowbar/crowbar/wiki/Barclamp-List)

###  Crowbar and Openstack

* [Crowbar Openstack user's guide (pdf)](https://github.com/crowbar/barclamp-openstack/blob/release/fred/master/crowbar_framework/public/openstack_users_guide.pdf)
* [RackSpace Openstack Reference Architecture](http://www.referencearchitecture.org/)
* [Crowbar-Openstack Networking Visio Diagram](https://github.com/crowbar/crowbar/wiki/Crowbar-Openstack-Networking-Visio)
* Nova
   * [knife-openstack for Crowbar installs](https://github.com/crowbar/crowbar/wiki/Crowbar-and-Knife-Openstack) (manage your OpenStack Nova nodes with Chef's awesome tool: "knife"
   * [[Nova Volume Tips]] - This is for OpenStack Essex in Crowbar (1.3 OpenStack/1.4 Crowbar)
* Swift
   * [Swift deployment tips](https://github.com/crowbar/crowbar/wiki/Swift--barclamp)

## Development

* [[Roadmap]] (and [[Release-notes]])
* [[How to contribute]]
* [[Crowbar Tree/Branch Structure]]
* [Automating workflow with the ./dev tool](https://github.com/crowbar/crowbar/blob/master/README.dev-and-workflow) *Great guide!*
* [Developing and Building Crowbar](https://github.com/crowbar/crowbar/wiki/Dev-tool-build) *Good Stuff!* 
* [Building Crowbar for Deployment](https://github.com/crowbar/crowbar/wiki/Build-Crowbar.ISO) *Another Great Guide!*
* [[Automated Testing]]
* [[Continuous Integration]] (CI)
* [[Coding style guidelines]]
* [[Tips and Tricks]]
* [[Barclamp: create & install steps]].  (only works on Crowbar 1.1 builds!)
* [[Packaging Barclamps]]
* [[Upgrade Notes]]
* [[admin_deploy.sh]] Script to deploy ISOs on VirtualBox quickly.
* [[admin_setup.sh]] 

## License

See [[license]] and [[Licenses-for-Components]] for details.