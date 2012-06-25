## Current Status (definitions: [[Crowbar-tree-branch-structure]])
* Head: 1.3 release (beta!)
* Stable: v1.2 tag (isos on http://crowbar.zehicle.com)
* Roadmap voting on Facebook: http://www.facebook.com/pages/Crowbar/248754248491140?sk=wall 

# Releases & Sprints (reverse chronological order)

## v2.0 [CONCEPTUAL PHASE] 
* include heterogeneous OS (OS can be different than Crowbar admin), 
* architecture changes to support external entity/managed nodes (required for switch, SAN, blade chassis). 
* [[Barclamp Wish List]]

## v1.4 [Release Candidate PHASE] OpenStack Essex & Cloudera v4
* [[OpenStack Essex Barclamps]]
* [[Cloudera Apache Hadoop Barclamps]]
* Identification of 10 GbE networks in interface list
* Dev Mode Additional UI pages to for Node Families, Conduit Mapping, Node Actions, Proposals
* Dev Mode Conversion from PDF help to integrated Markdown help

## v1.3 [RELEASE CANDIDATE]: Cloudera 3.7 & Crowbar Expansions
* updating core OS (Ubuntu 12.4 & 11.x, CentOS/RHEL 6.x)
* update discovery image to Centos6.2 (aka Sledgehammer)
* architecture design to support external entity/managed nodes (required for switch, SAN, blade chassis). 
* upgrade & patching 
* Focus on Cloudera Hadoop Integration (barclamp-cloudera is an alternative approach to the Hadoop barclamps)
* Ability to connect Crowbar admin server to external networks
* Network Visualization views
* Barclamp Import (beginning steps for upgrades)

Note: in 1.3 we are laying the foundations for gated check-ins using the dev tool scripts (dev.sh).   We are doing internal testing on the tool now but you can review the code.  In the next sprints, we will publish tips to install and build using the new dev tool process.  Consequently, you will see members of the Dell Crowbar team submitting pull requests rather than simply pushing code directly to trunk.

### Sprints
* Sprint 120425 Plan (no wiki page): QA / Hardening
* Sprint 120412 Plan (no wiki page): QA / Hardening
* Sprint 120329 Plan (no wiki page): Feature Complete (Cloudera 3.7 barclamp)
* [[Sprint 120315 Plan]]: Feature Freeze
* [[Sprint 120301 Plan]]: OpenStack Essex, Ubuntu 12.04 & Cloudera Manager Barclamps
* [[Sprint 120202 Plan]]: Development Focused (12g servers, RHEL 6.2, Cloudera)
* [[Sprint 120105 Plan]]: Evaluation & Design
* [[Sprint 120119 Plan]]: Implementation Begins

## v1.2 [LATEST STABLE]: OpenStack Diablo 

Tag: **v1.2** and [[Release-notes]]

This release is focused on supporting OpenStack Diablo but includes enhancements for upgrades, Hadoop, and additional OS support.  At this point, Crowbar is a stand alone product.

### Feature Highlights

* Central feature was OpenStack Diablo Final barclamps (tag "openstack-os-build")
* Improved barclamp packaging
* Added concepts for "meta" barclamps that are suites of other barclamps
* Proposal queue and ordering
* New UI states for nodes & barclamps (led spinner!)
* Install includes self-testing
* Service monitoring (bluepill)

### Sprints
* [[Sprint 111215]]: Release 1.2
* [[Sprint 111201]]: Release Finalization
* [[Sprint 111111]]: Release Candidate w/ OpenStack Diablo Final

## v1.1: Hadoop Release
The release (never officially tagged) added RHEL capabilities that were needed for the Dell | Cloudera Apache Hadoop solution.  The majority of that work was open sourced 11/29/11. 

### v1.0 [DEPRECATED]: OpenStack Cactus
The release was created to support OpenStack Cactus (Crowbar was integrated into it)