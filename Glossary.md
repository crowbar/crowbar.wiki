I found [[Getting Started (Newbie Guide)]] with Crowbar a bit challenging as a sysadmin, since I am unfamiliar with Chef and Ruby and a lot of the naming in the ruby community is brand, not functionally, focused.

_Please add to this page as you discover new terms_

### Deployment Architecture
* **Node **– A machine that has not been allocated and does not have a “Personality” associated to it 
* **Admin Node** – Node which the Crowbar/Chef servers run on
* **Compute Node** – Has a Nova Compute Personality, runs the Hypervisor
* **Controller Node** – Has the Nova-Controller/Keystone/… personality
   * Controller Nodes – can be one or many (ie  Keystone Controller, Swift-Proxy Controller, MySQL Controller,…)
* **Swift-Proxy Node** – Has the swift-proxy personality

### Crowbar Install Items
* Crowbar Installer –  Program to that is a virtual machine used to tftp a raw node that will take the Personality of the Admin Node
* Admin Install – install program that you run to create the Admin Node after the Installer has laid a base down on the hard drive
* Openstack ISO – the ISO that is used to create the Admin Node for Openstack (based Ubuntu OS)
* Hadoop ISO -  the ISO that is used to create the Admin Node for Hadoop (based on RedHat OS)
* **[bluepill](https://github.com/arya/bluepill)** - a process/daemon monitor written in ruby.
and the set of machines to deploy the different roles onto.
* **[rainbows](http://rainbows.rubyforge.org/)** - a ruby web/application server

### Crowbar UI & Chef Items
* **proposal** - A crowbar construct which provides configuration for the deployment of a cluster. includes configuration 
* **[chef](http://www.opscode.com/chef/)** - an automated configuration management platform.
* **cookbook** - a collection of chef recipes which "knows" how to deploy a set of technology
* **recipe** - a group of chef scripts (written in Chef/Ruby) and templates used by chef to deploy a unit of functionality.

