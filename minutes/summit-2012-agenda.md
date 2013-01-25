##The agenda for the Design Summit is as follows:
•&nbsp;&nbsp;&nbsp; 8:30 (45 mins): Crowbar 2.0 Challenges &amp; Objectives
•&nbsp;&nbsp;&nbsp; 9:15 (30 mins): Packaging and Delivery
•&nbsp;&nbsp;&nbsp; 9:45 (15 mins) Break
•&nbsp;&nbsp;&nbsp; 10:00 (30 mins): Networking
•&nbsp;&nbsp;&nbsp; 10:30 (30 mins): Data Representation and Framework
•&nbsp;&nbsp;&nbsp; 11:00 (30 mins): Next Steps, Future meetings &amp; work assignments
•&nbsp;&nbsp;&nbsp; 11:30 official content ends &amp; lunch
•&nbsp;&nbsp;&nbsp; 12:00 (30 mins) breakout sessions based on discussions above, TBD during summit
•&nbsp;&nbsp;&nbsp; 12:30 (30 mins) breakout sessions based on discussions above, TBD during summit
•&nbsp;&nbsp;&nbsp; 1:00 (30 mins) breakout sessions based on discussions above, TBD during summit
•&nbsp;&nbsp;&nbsp; 1:30 (30 mins) breakout sessions based on discussions above, TBD during summit
•&nbsp;&nbsp;&nbsp; 2:00 meeting ends


## Intro

1.&nbsp; Legals
&nbsp;&nbsp; * Friend DA – we have not published Summit attendees names – you can disclose (please do!), do not discose others.
&nbsp;&nbsp; * All other content from Summit will be public
&nbsp;&nbsp; * Contributor agreements are needed if you want to add
1.&nbsp; Format
&nbsp;&nbsp; * Discussion, not review
&nbsp;&nbsp; * Limit time on “big idea” focus on changes to enable use case
&nbsp;&nbsp; * Follow-up w/ open weekly sync meetings
1. Design objectives
&nbsp;&nbsp; * Get back to working stable
&nbsp;&nbsp; * Incremental architecture
&nbsp;&nbsp; * Automation &amp; testing
&nbsp;&nbsp; * Open development&nbsp;
1. Background
&nbsp;&nbsp; * why refactor?&nbsp; early assumptions served us well
1. Use Case Approach












## Packaging &amp; Delivery
* Pull From Source vs Online Mode
&nbsp;&nbsp; * online mode lets you referene the original repos
&nbsp;&nbsp;&nbsp;&nbsp; * this is required for heterogeneous
&nbsp;&nbsp;&nbsp;&nbsp; * begining path is to have the admin node be the "center of the local universe"
&nbsp;&nbsp;&nbsp;&nbsp; * current implementation is through caching proxies&nbsp;
&nbsp;&nbsp;&nbsp;&nbsp; * how is the proxy caching staged?
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * we could provide validated caches so that people would not have to "go to the bleed edge Internet" - not committed
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * customers usually have a validated dev, flowing to production
&nbsp;&nbsp;&nbsp;&nbsp; * SuSE is using SMT (subscription management tool) - allows users to pull packages from a local cache and build a dev testing cache
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * already integrated into their version of Crowbar
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * this is missing from other distributions, so we need to figure it out
&nbsp;&nbsp; * design would be that there are multiple Crowbar instances so we could upgrade Crowbar
&nbsp;&nbsp; * why install from source
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * it's a dev concern if you are making changes that are not in packages (testing)
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * production for changes that are non gated or merged
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * could we use an RPM generator?&nbsp; this is something to consider - matches current model
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * packages do things that are more than just code - we need to consider that
&nbsp;&nbsp; * delivery of Crowbar
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * big ISO is still needed for offline install, but proxy cache can be pre-populated
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * people want barclamps setup as packages
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * FPM could scale to more distributions (<a href="https://github.com/jordansissel/fpm/)">https://github.com/jordansissel/fpm/)</a>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * we don't want a HUGE RPM - we need to have a barclamp RPM &amp; barclamp packages RPM (install or not)
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * RPM to populate the cache
&nbsp;&nbsp;&nbsp; * SUSE has packaged crowbar along repo lines, e.g. there is a crowbar package and crowbar-barclamp-* packages
&nbsp;&nbsp;&nbsp;&nbsp;
## Heterogeneous OS
&nbsp;&nbsp;&nbsp; * this needs to be for "non-Crowbar" OS like Solaris, ESXi, Windows, Switches...
&nbsp;&nbsp;&nbsp; * Opscode has a new tool in development called metarepo that supports apt and yum and builds versioned repos based on mirrors or files and tracks changes over time
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href="https://github.com/adamhjk/metarepo">https://github.com/adamhjk/metarepo</a>
&nbsp;&nbsp;&nbsp; * how&nbsp; do we make baremetal as similar to cloud as possible
&nbsp;&nbsp;&nbsp; * why not use Cobbler - does not use autodiscovery, does not using everything
&nbsp;&nbsp;&nbsp; * why Razor (GPL) - wanted provisioning to be more decoupled than Crowbar
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * auto-inventory, PXE boots a micro OS in RAM that runs factor to populate an inventory database
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * tag rules get passed to a config rules
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * config rules tell the system how to configure/model the system based on the tags
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * important feature was to make sure it was not coupled to Puppet
&nbsp;&nbsp;&nbsp; *&nbsp;&nbsp; (GPL)
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * not using Cobbler
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * needed managing of DHCP &amp; kickstart
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * user can define burn in tests and other things
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * node gets commissions and shuts off
&nbsp;&nbsp;&nbsp; * Dreamhost is using Nephology (BSD) - is a flat bare metal provisioning system.&nbsp; many-to-many.&nbsp; very decoupled from everything, not monolithic
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * <a href="https://github.com/edolnx/nephology-server-perl">https://github.com/edolnx/nephology-server-perl</a>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * <a href="https://github.com/edolnx/nephology-client">https://github.com/edolnx/nephology-client</a>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * <a href="https://github.com/puppetlabs/razor">https://github.com/puppetlabs/razor</a>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * boots into an iPXE image that sends information
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * configuraiton comes from provisioning server
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * matches DMI information that's needed
* It looks like everyone is doing very similar activities (Rackspace &amp; HP have similar tools too)
* Crowbar uses Sledgehammer
&nbsp;&nbsp;&nbsp; * we need to be able to run tools from it for configuration
&nbsp;&nbsp;&nbsp; * we have a version that does both ohhi and factor
&nbsp;&nbsp;&nbsp; * waits in state for further action (could be expanded to power down instead of hold)
&nbsp;&nbsp;&nbsp; * deployer barclamp manages this process, could have a rules engine
* Late binding is very important for our desire of this process
* Could a design goal for Crowbar to be pluggable?
&nbsp;&nbsp; * Crowbar does not distingish between RAID configuration and app configuration
&nbsp;&nbsp; * the controll of&nbsp; the sledgehammer pieces is integrated into the orchestration


## Networking
* Crowbar networking is confusing
&nbsp;&nbsp; * Admin network is set the the time of the time of install
&nbsp;&nbsp; * Fixing networking requires really looking at the network barclamp
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * we need better modeling of the data
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * this is carried w/ the database refactoring
&nbsp;&nbsp;&nbsp; * 1st class API around creating and removing networks
&nbsp;&nbsp;&nbsp; * not trying to fix that admin network is a high stakes config, more trying to decouple the rest of the network from the admin config

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
## Data Representation &amp; Framework (CMDB agnostic)
* how tightly coupled are the modules to each other?
&nbsp;&nbsp; * are attributes injected, assumed, requested?
&nbsp;&nbsp;&nbsp; * APIs are important - classes that search for dependencies
&nbsp;&nbsp;&nbsp; * sometimes you have to export things to the database ("secondary class")
&nbsp;&nbsp;&nbsp; * orchestration class is at the heart of coordinating between deploy scripts
* crowbar is acting as the node DB - it's the wrapper that starts the chain
* we get feedback from community that our recipes are not externally consumable because of Crowbarisms
&nbsp;&nbsp; * we put stuff into the recipes that link cookbooks together
&nbsp;&nbsp; * network configuration is the biggest offender - if you want a network, you have to poke into another barclamp
* we expect that we'll inject attributes into the modules/recipes
&nbsp;&nbsp; * e.g.: cassandra script that has the networking pushed in as attributes
* this transcendes search
&nbsp;&nbsp; * search will still work, but...
&nbsp;&nbsp; * crowbar takes an active role of configuraiton (we don't use convergence)
&nbsp;&nbsp; * crowbar pushes the configuration, does not wait
* orchestration is not convergence - order and operation matters
&nbsp;&nbsp; * we don't rely on the converengce mechanisms, we push it and test it
* modules/recipes would be 100% attribute driven
* we want to use upstreams
&nbsp;&nbsp; * we are responsible for pushing upstream where the parameterization was not done correctly
&nbsp;&nbsp; * e.g.: you can't have "ip_address" as the way to code networking, need to be more generic
&nbsp;&nbsp; * most of the CMDBs have a way to create resonable defaults, so we can deal w/ the lack of attributes
&nbsp;&nbsp; * we see that there is a community drive to do this
&nbsp;&nbsp; * in bound and out bound attributes so that you know where to find the API end-points
* we talk about "API" but that may just be that we're talking about an agreed namespace
&nbsp;&nbsp; * we need to formalize how we give input/output
&nbsp;&nbsp; * the CMDBs don't care about this data is shared
* A barclamp should know the information it needs for it's "immediate decisions"
&nbsp;&nbsp; * we are trying to limit the amount of data that is pulled out and stored
&nbsp;&nbsp; * we are starting from none, adding more
&nbsp;&nbsp; * barclamp defines what data it needs (that's pretty straight forward)
&nbsp;&nbsp; * this goes back and forth - barclamp need both an injector and an abstractor
* the generic facts in Puppet - are they replicated into Crowbar?
&nbsp;&nbsp;&nbsp; * most of the facts (especially the common ones) would be handled by the abstraction&nbsp;
&nbsp;&nbsp;&nbsp; * "data of intent" would be the barclamp information, not the "data of reality"
&nbsp;&nbsp;&nbsp; * the monitoring views in Crowbar are supposed to be tied to reality

## Concluding Action Items
* Baremetal Bringup
&nbsp;&nbsp; * create an abstraction layer for provisioning [Morphlabs]
&nbsp;&nbsp; * API for machine provisioning (Nova API?)
&nbsp;&nbsp; * take on provising of non-linux operating systems [Morphlabs]
* Networking Abstractions
* Online / Staged Changes / Proxy [SUSE]&nbsp;
* Pull from Source
&nbsp;&nbsp; * consolidate of modules
* CMDB abstraction [Morphlabs/Puppet Labs/enStratus] [SUSE]
* Process related issues [SUSE]
* API definition (places where &amp; how to define)
* Rails3 &amp; DB migration
* Security
* Proxy nodes
* Operational intergration.

## Parking Lots
* Pluggable Monitoring
&nbsp;&nbsp; * Allowing changing over to Zenoss
&nbsp;&nbsp; *&nbsp;
* Security
&nbsp;&nbsp; * Access management
&nbsp;&nbsp; * Authentization
&nbsp;&nbsp; * Missing Security Audit
* Stable API for Crowbar
&nbsp;&nbsp; * Hardware API that looks like a cloud
&nbsp;&nbsp; * Use of the Nova API
&nbsp;&nbsp; * What should the API do?&nbsp; What are some of the use case
&nbsp;&nbsp; * Event Queue based notification
* Process&nbsp;
&nbsp;&nbsp; * Dev Tool issues that prevent working in the Suse org.&nbsp; This is a very important issue for SUSE and will certainly be an inhibitor for other orgs joining the project too.
&nbsp;&nbsp;&nbsp;&nbsp; - dev tool pollutes git history with excessive merges
&nbsp;&nbsp;&nbsp;&nbsp; - needs to support team-based development.&nbsp; Tim Serong started a thread about this that seems to have died <a href="http://lists.us.dell.com/pipermail/crowbar/2012-April/001096.html">http://lists.us.dell.com/pipermail/crowbar/2012-April/001096.html</a>
&nbsp;&nbsp; * built in-testing/CI
&nbsp;&nbsp; * github &amp; issue tracker
&nbsp;&nbsp;&nbsp;&nbsp; - with mailing lists alone, issues cannot be tracked properly, e.g. which issues are resolved, with are still outstanding, who is working on the issues, etc.
&nbsp;&nbsp; * Documentation not being in sources
&nbsp;&nbsp;&nbsp;&nbsp; - Use Textinfo or Docbook?
&nbsp;&nbsp; * FHS compliance - log files are not in a consistent place.
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - Logs are considered variable data and should not be under /opt
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - /updates is not a permitted top-level directory
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; - files like bc-network.json should be under /etc/opt not /opt
&nbsp;&nbsp; * Coding standards, not documented / not complied with
&nbsp;&nbsp;&nbsp;&nbsp; - Coding standards doc should require all commits contain corresponding doc changes
* Operational Tooling
&nbsp;&nbsp; * no good ways to tie Nagios into a warning system
&nbsp;&nbsp; * change the log monitoring to move to external or roll into barclamp
&nbsp;&nbsp; * really up the operational caliber of the running system
* Event Queue



