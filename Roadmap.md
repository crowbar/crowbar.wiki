## Current Status

* Head: 1.3 release (unstable!)
* Stable: v1.2 tag (isos on http://crowbar.zehicle.com)
* Roadmap voting on Facebook: http://www.facebook.com/pages/Crowbar/248754248491140?sk=wall 

# Releases & Sprints (reverse chronological order)

## v1.3 [DEV PHASE, UNSTABLE]: Crowbar Expansions
We are continuing to vet ideas for this release.  Top feature candidates include:

* updating core OS (Ubuntu 11.x, RHEL 6.x)
* include heterogeneous OS (OS can be different than Crowbar admin), 
* architecture changes to support external entity/managed nodes (required for switch, SAN, blade chassis). 
* upgrade & patching 
* Focus on Cloudera Hadoop Integration (instead of effort on Hadoop barclamps)
* Ability to connect Crowbar admin server to external networks

### Sprints
* [[Sprint 120105]]: Evaluation & Design
* [[Sprint 120119]]: Implementation Begins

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
