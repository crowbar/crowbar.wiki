<b>New information will be added at the top.  The master page for this information is </b><a href="https://github.com/dellcloudedge/crowbar/wiki/Crowbar-2.0"><b>https://github.com/dellcloudedge/crowbar/wiki/Crowbar-2.0</b></a>

Current Sprint: <http://crowbar.sync.in/sprint1004>

## Call in information
    * Monday 7/16 at 10am CDT: Pre-briefing for Crowbar 2.0
    * Session recording: <http://youtu.be/9OEAFvczCGo>

The Design Summit on 7/20 notes are posted <http://crowbar.sync.in/crowbar2-summit>

## Topics being Covered

### Brief Agenda

* Intro (15 mins)
   * Brief &amp; Summit Objectives
   * Expected Audiences &amp; Goals        
   * Brief Format
   * Refactor / Design Objectives
   * Legals <https://github.com/dellcloudedge/crowbar/wiki/license>
   * Technical Background - <http://crowbar.sync.in/crowbar2-core>
* Presentation Topics
   * Network Models (20 min) - <http://crowbar.sync.in/crowbar2-network>
   * Online Mode (20 min) - <http://crowbar.sync.in/crowbar2-online>
   * Pull From Source (20 min)  - <http://crowbar.sync.in/crowbar2-pullsource>       
   * Heterogeneous Operating Systems (20 min) - <http://crowbar.sync.in/crowbar2-multi-os>
   * Attribute Driven Recipes (20 min) - <http://crowbar.sync.in/crowbar2-attributeconfig>
* Closing (5 min)

## Design objectives (from <http://wp.me/pF6d2-sZ)>

Our technical objective for Crowbar 2.0 is to simplify and streamline development efforts as the development and user community grows. We are seeking to:

1. simplify our use of Chef and eliminate Crowbar requirements in our Opscode Chef recipes.
   1. reduce the initial effort required to leverage Crowbar
   1. opens Crowbar to a broader audience (see Upstreaming)
1. provide heterogeneous / multiple operating system deployments. This enables:
   1. multiple versions of the same     OS running for upgrades
   1. different operating systems operating simultaneously (and deal with heterogeneous packaging issues)
   1. accommodation of no-agent systems like locked systems (e.g.: virtualization hosts) and switches (aka external entities)
   1. UEFI booting in Sledgehammer
1. strengthen networking abstractions
   1. allow networking configurations to be created dynamically (so that users are not locked into choices made before Crowbar deployment)
   1. better manage connected operations
   1. enable pull-from-source deployments that are ahead of (or forked from) available packages.
1. improvements in Crowbar's core database and state machine to enable
   1. larger scale concerns
   1. controlled production migrations and upgrades
1. other important items
   1. make documentation more coupled to current features and easier to maintain
   1. upgrade to Rails 3 to simplify code base, security and performance
   1. deepen automated test coverage and capabilities

Beyond these great technical targets, we want Crowbar 2.0 is to address barriers to adoption that have been raised by our community, customers and partners. We have been tracking concerns about the learning curve for adding barclamps, complexity of networking configuration and packaging into a single ISO.


