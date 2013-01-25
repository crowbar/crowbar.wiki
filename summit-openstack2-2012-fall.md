OpenStack Stack Mini Conf
=======

Agenda:

<ul><li>Design<ul><li>attribute injection</li
><li>reduce number of searches in recipes</li
><li>pluggable CMDB backends (first implementation: Chef)</li
><li>discovery/inventory via Chef/ohai vs. policy in Crowbar DB</li
><li>config instance aggregate (formerly 'proposal') translates to instance of CMDBRun class<ul><li>sub-objects: CMDB event / attributes</li></ul
></li></ul
></li
><li>2.0 ship readiness<ul><li><a href="http://crowbar.sync.in/ShipReady">http://crowbar.sync.in/ShipReady</a></li
><li><a href="http://crowbar.sync.in/sprint1011">http://crowbar.sync.in/sprint1011</a></li
><li>testing<ul><li><a href="http://crowbar.sync.in/sprint1004">http://crowbar.sync.in/sprint1004</a></li
><li><a href="https://github.com/dellcloudedge/crowbar/wiki/Automated-Testing">https://github.com/dellcloudedge/crowbar/wiki/Automated-Testing</a></li></ul
></li
><li>move to SUSE's postgres barclamp</li></ul
></li
><li>./dev branching post-flatten<ul><li>SUSE needs a stable branch for SUSE Cloud 1.0 maintenance<br/>
</li></ul
></li></ul
>Off-topic:

<ul><li>upgrades<ul><li>no current plans for from 1.0 to 2.0</li
><li>but could aim for semi-automated halfway house<ul><li>e.g. documentation + scripts for export/import</li
><li>in theory no need for export/import since Chef should be able to do discovery</li></ul
></li
><li>likely a goal for 2.0 onwards</li
><li>json files have version number</li
><li>aiming for better schema semantics for 2.0<br/>
</li></ul
></li></ul
><a href="http://crowbar.sync.in/OpenStackFall12Summit">http://crowbar.sync.in/OpenStackFall12Summit</a>


