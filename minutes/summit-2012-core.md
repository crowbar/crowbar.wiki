Video: <a href="http://youtu.be/9OEAFvczCGo">http://youtu.be/9OEAFvczCGo</a>

# Crowbar 2 Core Technologies

## Brief &amp; Summit Objectives
Warn users &amp; developers about changes – we decided it was easier to make them as a batch
Get people to help – we are enabling a lot of potential features but only advancing a subset.

## Expected Audiences &amp; Goals
50% OpenStack -&gt; Goal: get to Folsom faster
30% Crowbar as general -&gt; Goal: use Crowbar to handle more generic Ops
20% Hadoop -&gt; Goal: improve performance and scale of Hadoop

## Refactor / Design Objectives
Get back to working stable as soon as possible – we are laying a foundation, not completing features.
Incremental architecture approach – we are making changes to unlock the architecture
Automation &amp; testing – we want more!
Open development – we will continue to do check-ins, commits and pull-requests as our normal process.

## Legals
If you want to be a contributor, please complete the company or individual agreements.&nbsp; See <a href="https://github.com/dellcloudedge/crowbar/wiki/License">https://github.com/dellcloudedge/crowbar/wiki/License</a>

## Technical Background

Crowbar 2 refactor is needed because there are interlocking changes to database, networking, configuration and operating system management changes that had to be done as a group.

## Core, not up for discussion

### Moving to a database (Chef will not be the primary database)
Allows improve scale and eliminates race conditions from Chef data

### Changing to Rails 3&nbsp;
Moderize the code base - includes user management
- Which version of Ruby is targeted? Will 1.8.7 be supported still? (It would be important for us to still see 1.8.7 supported)
- We are using RVM

### Dynamic documentation
Allows documentation (in markdown) to be kept w/ the barclamps and merged into a master document dynamically.

### Barclamp SDK
Makes it easier to create new barclamps.&nbsp; Works with <a href="http://crowbar.sync.in/crowbar2-attributeconfig">http://crowbar.sync.in/crowbar2-attributeconfig</a> feature

### Big Disk Support (UEFI)
Enable Sledgehammer booting and configuration of disks &gt; 2Tb


