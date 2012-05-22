[[OpenStack-Essex-Barclamps]] Deploy Day is scheduled for May 31st.

Planned Sites:
   * **Internet**: 
      * Twitter - Follow @DellCrowbar on Twitter
      * Skype - ping dellcrowbar with the word "essex barclamp" and we'll pull you into the "OpenStack Essex" group 
   * **Austin**, Location TBD

   * **Boston**, Location TBD

   * **Sunnyvale, CA** : Silicon Valley Cloud Center, 222 Caspian Dr., Sunnyvale, CA 94089 [map](http://maps.google.com/maps?q=222+Caspian+Dr.,+Sunnyvale,+CA+94089&hl=en&sll=37.0625,-95.677068&sspn=41.139534,85.957031&t=h&hnear=222+Caspian+Dr,+Sunnyvale,+California+94089&z=16&iwloc=A)

   * **New York City**, Location is in process - but we're open to large, well connected locations - contact judd_maltin@dell.com
   * others?  Contact Rob Hirschfeld to volunteer.

TO BE UPDATED......

We will have sessions at the top of every hour (recorded and posted).  The sessions will have 5 minutes of coordination and then dig into different topics.  The tentative order is:

* 10 EST (9 C/7 P) - Setup Install Environment
* 11 EST Kickoff & DevStack
* 12 EST Keystone & Nova
* 1 EST Crowbar
* 2 EST Chef
* 3 EST Demo of where we are
* 4 EST Quantum

------------
Stuff To Do
------------
There is a collection of open items on [[this page|https://github.com/dellcloudedge/crowbar/wiki/Hack-Coordination ]]. Feel free to add your ideas and update status for stuff you're working on! 

We're actively working on the key components (keystone, nova and Horizon) - and will update the status as the github branch comes together.

----------------
Participants
----------------

Please RSVP if you plan to be at a physical location (so we can order food):

* Austin http://www.meetup.com/OpenStack-Austin/ 
* Boston http://www.meetup.com/OpenStack-Boston/
* Others?  Please volunteer!

```
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Name             | Company     | Github       | Skype             | Twitter         |  Location          |
    +==================+=============+==============+===================+=================+====================+
    | Rob Hirschfeld   | Dell        | CloudEdge    | DellCrowbar       | @Zehicle        | Austin (TechRanch) |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Greg Althaus     | Dell        |  galthaus    | greg.althaus      |                 | Austin (TechRanch) |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Andi Abes        | Dell        | a_abes       | a_abbes           | @a_abes         | Boston             |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Dave Lapsley     | Nicira      | davlap       | davidlapsley      | @davlaps        |Boston/San Francisco|
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Matt Ray         | Opscode     | mattray      | matthewhray       | @mattray        | Austin             |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Jason Cannavale  | Rackspace   | jcannava     | jasoncannavale    | @jcannava       | San Antonio        |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Keith Hudgins    | Enstratus   | khudgins     | khudgins42        | @keithhudgins   | Atlanta            |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Evan Callicoat   | Rackspace   | Apsu         | vizgot            | @thediopter     | San Antonio        |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Scott Purcell    | Dell        | texastwister |                   | @texastwister   | Round Rock, TX     |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Neil Jubinville  | Orbital Software Solutions | njubinvi          |                 | Alberta, Canada    |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    | Paul Webster     | Dell        | Paul-Webster | campaw14          | @campaw         | Nashua, NH         |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    |                  |             |              |                   |                 |                    |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
    |                  |             |              |                   |                 |                    |
    +------------------+-------------+--------------+-------------------+-----------------+--------------------+
```




----------------
Target and scope 
----------------

* Get deployers in the  community on the same channel, and work together to resolve deployment issues 
* All are welcomed, for all OS's Config mgmt systems and idioms.
* deploy Essex-4 milestone:
   - Keystone light switch over (integ into glance, nova, swift & horizon)
   - Nova updates, and API extension support
   - Quantum, in some basic mode, at a minimum with:
     + Basic VLAN plugin (no OpenVSwitch)
     + multi machine deployment
* If you are following the [[Dev tool build]] instructions to create an ISO or barclamps for the install, you should use "./dev build --os ubuntu-12.04 --release development --branch openstack-os-build"
* My team's primary focus would be around using chef cookbooks that can be stand alone or integrated into bigger solution
* Packages to use. Options include:
   - Ubuntu is putting out Precise and Oneric Packages
   - RCB is putting out packages for Oneric
   - Fedora? Redhat? Others?
   - Install from Tarball ? PPA?



----
Prep work and assumed knowledge
----

The intent of this get together is to have a high bandwidth integration session, aimed at getting as many issues and  problems resolved. It is not meant as a tutorial or gentle intro (think 300 level class).
To be effective, before the actual day of:

* pick a deployment technology (puppet, Chef, devStack, devStackPY)

  * get to know the tweaks required to deploy a multi-node environment using this technology

* pick an area of openstack to focus on, and get familiar with it

  * read the code, and the docs 
  * play with it
  * love it

++++
What will you need
++++

The focus of this effort is on multi-host deployments - so you would need to either:

* have a 3 node (ideally isolated) hardware based setup
* have a virtual environment (VMware, VirtualBox etc) that is capable of running:

  * at least 3 nodes, with 1GB memory each 
  * flexible networking configuration



Below are some pointers and resources that might be useful.


----
Resources
----

+++++
Essex resources
+++++

Release notes for Essex: http://wiki.openstack.org/ReleaseNotes/Essex

Nova compute API extensions: https://github.com/openstack/nova/tree/master/nova/api/openstack/compute/contrib

Canonical's Jenkins build machine: https://jenkins.qa.ubuntu.com/view/Precise%20OpenStack%20Testing/

Devstack install script: http://devstack.org/stack.sh.html




++++++
Quantum
++++++

Quantum wiki http://wiki.openstack.org/Quantum and github, with a great set of references: https://github.com/openstack/quantum

Linux bridge plugin http://wiki.openstack.org/Quantum-Linux-Bridge-Plugin  and the excellent readme: https://github.com/openstack/quantum/tree/master/quantum/plugins/linuxbridge

+++++
Crowbar
+++++
Crowbar Wiki / Github https://github.com/dellcloudedge/crowbar/wiki/

Built Install ISO's http://crowbar.zehicle.com/

Robs blog  http://robhirschfeld.com/tag/crowbar/

+++++
Chef
+++++
Openstack with chef: http://wiki.opscode.com/display/chef/Deploying+OpenStack+with+Chef

Chef basics: http://wiki.opscode.com/display/chef/Chef+Basics

Just enough ruby for chef: http://wiki.opscode.com/display/chef/Just+Enough+Ruby+for+Chef

*****
Skype IM History
*****
