If you want to get involved, please see the [[development]] page.

## Current status (definitions: [[Crowbar-tree-branch-structure]])

* Stable: v1.6 "Pebbles"
* Next stable: v1.7 "Roxy"
* Head (a.k.a. trunk or master): v2.0

## Releases & Sprints (reverse chronological order)

### (in progress) v2.0

* Major architectural overhaul and rewrite of Crowbar
* See [[Crowbar 2.0]] page for details

### (in progress) v1.7(?) "Roxy"

* The base of our next [[Openstack Havana]] and [[Cloudera Hadoop]] solutions
* Under heavy development right now.
* `release/roxy/master` on github
* Now supports [[Docker]]!

### v1.6.1 "Mesa"

* `release/mesa-1.6.1/master` on github
* 2013.1.2 or 2013.1.3 Grizzly version of OpenStack based upon availability.
* Mesa 1.6.1 is in active development

### v1.6 "Mesa"

* Updates for some Grizzly components and some other minor fixes.
* `release/mesa-1.6/master` on github
* Deploys the 2013.1.1 Grizzly version of OpenStack.

### v1.6 "Pebbles"

* Active community branch (e.g. formed basis for SUSE Cloud 2.0)
* Deploys the 2013.1.2 Grizzly version of OpenStack.
* `release/pebbles/master` on github
* Pebbles contains more features than Mesa 1.6, but is less stable because it is in active development.

### Hadoop 2.3 Release (completed 2013/7/1)

* based on "Pebbles" 1.6 Crowbar
* Incorporates Cloudera Manager 4.5.2, Impala 1.0 GA
* Auto-deployment of Cluster using the Cloudera Manager API
* RedHat 6.4 / Centos 6.4 update

### Hadoop 2.2 Release

* based on "Wilma" Crowbar
* Incorporates CDH 4.2 and Cloudera Manager 4.5
* Incorporates Cloudera Navigator and BDR

### Hadoop 2.1 Release

* based on "Fred" Crowbar
* UEFI booting for >2 TB disk drives
* support for PowerEdge C8000 hardware

### v1.5 "Betty": OpenStack Essex 2

* Update to include latest Essex bits
* Beta for Folsom support including Pull from Source feature

### v1.4 "Fred": OpenStack Essex & Cloudera v4

* [[OpenStack Essex Barclamps]]
* [[Cloudera Apache Hadoop Barclamps]]
* Identification of 10 GbE networks in interface list
* Dev Mode Additional UI pages to for Node Families, Conduit Mapping, Node Actions, Proposals
* Dev Mode Conversion from PDF help to integrated Markdown help

### v1.3 "Elefante": Cloudera 3.7 & Crowbar Expansions

* updating core OS (Ubuntu 12.4 & 11.x, CentOS/RHEL 6.x)
* update discovery image to Centos6.2 (aka Sledgehammer)
* architecture design to support external entity/managed nodes (required for switch, SAN, blade chassis).
* upgrade & patching
* Focus on Cloudera Hadoop Integration (barclamp-cloudera is an alternative approach to the Hadoop barclamps)
* Ability to connect Crowbar admin server to external networks
* Network Visualization views
* Barclamp Import (beginning steps for upgrades)

Note: in 1.3 we are laying the foundations for gated check-ins using the dev tool scripts (dev.sh).   We are doing internal testing on the tool now but you can review the code.  In the next sprints, we will publish tips to install and build using the new dev tool process.  Consequently, you will see members of the Dell Crowbar team submitting pull requests rather than simply pushing code directly to trunk.

#### Sprints

* Sprint 120425 Plan (no wiki page): QA / Hardening
* Sprint 120412 Plan (no wiki page): QA / Hardening
* Sprint 120329 Plan (no wiki page): Feature Complete (Cloudera 3.7 barclamp)
* [[Sprint 120315 Plan]]: Feature Freeze
* [[Sprint 120301 Plan]]: OpenStack Essex, Ubuntu 12.04 & Cloudera Manager Barclamps
* [[Sprint 120202 Plan]]: Development Focused (12g servers, RHEL 6.2, Cloudera)
* [[Sprint 120105 Plan]]: Evaluation & Design
* [[Sprint 120119 Plan]]: Implementation Begins

### v1.2 "Fledermaus": OpenStack Diablo

[[Release-notes]]

This release is focused on supporting OpenStack Diablo but includes enhancements for upgrades, Hadoop, and additional OS support.  At this point, Crowbar is a stand alone product.

#### Feature Highlights

* Central feature was OpenStack Diablo Final barclamps (tag "openstack-os-build")
* Improved barclamp packaging
* Added concepts for "meta" barclamps that are suites of other barclamps
* Proposal queue and ordering
* New UI states for nodes & barclamps (led spinner!)
* Install includes self-testing
* Service monitoring (bluepill)

#### Sprints

* [[Sprint 111215]]: Release 1.2
* [[Sprint 111201]]: Release Finalization
* [[Sprint 111111]]: Release Candidate w/ OpenStack Diablo Final

### v1.1: Hadoop Release

The release (never officially tagged) added RHEL capabilities that were needed for the Dell | Cloudera Apache Hadoop solution.  The majority of that work was open sourced 11/29/11.

#### v1.0 [DEPRECATED]: OpenStack Cactus

The release was created to support OpenStack Cactus (Crowbar was integrated into it)