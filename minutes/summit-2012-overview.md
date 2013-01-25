<b>New information will be added at the top.&nbsp; The master page for this information is </b><a href="https://github.com/dellcloudedge/crowbar/wiki/Crowbar-2.0"><b>https://github.com/dellcloudedge/crowbar/wiki/Crowbar-2.0</b></a>

Current Sprint: <a href="http://crowbar.sync.in/sprint1004">http://crowbar.sync.in/sprint1004</a>

## Call in information
&nbsp;&nbsp;&nbsp; * Monday 7/16 at 10am CDT: Pre-briefing for Crowbar 2.0
&nbsp;&nbsp;&nbsp; * Session recording: <a href="http://youtu.be/9OEAFvczCGo">http://youtu.be/9OEAFvczCGo</a>

The Design Summit on 7/20 notes are posted <a href="http://crowbar.sync.in/crowbar2-summit">http://crowbar.sync.in/crowbar2-summit</a>

## Topics being Covered

### Brief Agenda

* Intro (15 mins)
&nbsp;&nbsp; * Brief &amp; Summit Objectives
&nbsp;&nbsp; * Expected Audiences &amp; Goals&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
&nbsp;&nbsp; * Brief Format
&nbsp;&nbsp; * Refactor / Design Objectives
&nbsp;&nbsp; * Legals <a href="https://github.com/dellcloudedge/crowbar/wiki/license">https://github.com/dellcloudedge/crowbar/wiki/license</a>
&nbsp;&nbsp; * Technical Background - <a href="http://crowbar.sync.in/crowbar2-core">http://crowbar.sync.in/crowbar2-core</a>
* Presentation Topics
&nbsp;&nbsp; * Network Models (20 min) - <a href="http://crowbar.sync.in/crowbar2-network">http://crowbar.sync.in/crowbar2-network</a>
&nbsp;&nbsp; * Online Mode (20 min) - <a href="http://crowbar.sync.in/crowbar2-online">http://crowbar.sync.in/crowbar2-online</a>
&nbsp;&nbsp; * Pull From Source (20 min)&nbsp; - <a href="http://crowbar.sync.in/crowbar2-pullsource">http://crowbar.sync.in/crowbar2-pullsource</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
&nbsp;&nbsp; * Heterogeneous Operating Systems (20 min) - <a href="http://crowbar.sync.in/crowbar2-multi-os">http://crowbar.sync.in/crowbar2-multi-os</a>
&nbsp;&nbsp; * Attribute Driven Recipes (20 min) - <a href="http://crowbar.sync.in/crowbar2-attributeconfig">http://crowbar.sync.in/crowbar2-attributeconfig</a>
* Closing (5 min)

## Design objectives (from <a href="http://wp.me/pF6d2-sZ)">http://wp.me/pF6d2-sZ)</a>

Our technical objective for Crowbar 2.0 is to simplify and streamline development efforts as the development and user community grows. We are seeking to:

1. simplify our use of Chef and eliminate Crowbar requirements in our Opscode Chef recipes.
&nbsp;&nbsp; 1. reduce the initial effort required to leverage Crowbar
&nbsp;&nbsp; 1. opens Crowbar to a broader audience (see Upstreaming)
1. provide heterogeneous / multiple operating system deployments. This enables:
&nbsp;&nbsp; 1. multiple versions of the same&nbsp;&nbsp;&nbsp;&nbsp; OS running for upgrades
&nbsp;&nbsp; 1. different operating systems operating simultaneously (and deal with heterogeneous packaging issues)
&nbsp;&nbsp; 1. accommodation of no-agent systems like locked systems (e.g.: virtualization hosts) and switches (aka external entities)
&nbsp;&nbsp; 1. UEFI booting in Sledgehammer
1. strengthen networking abstractions
&nbsp;&nbsp; 1. allow networking configurations to be created dynamically (so that users are not locked into choices made before Crowbar deployment)
&nbsp;&nbsp; 1. better manage connected operations
&nbsp;&nbsp; 1. enable pull-from-source deployments that are ahead of (or forked from) available packages.
1. improvements in Crowbar's core database and state machine to enable
&nbsp;&nbsp; 1. larger scale concerns
&nbsp;&nbsp; 1. controlled production migrations and upgrades
1. other important items
&nbsp;&nbsp; 1. make documentation more coupled to current features and easier to maintain
&nbsp;&nbsp; 1. upgrade to Rails 3 to simplify code base, security and performance
&nbsp;&nbsp; 1. deepen automated test coverage and capabilities

Beyond these great technical targets, we want Crowbar 2.0 is to address barriers to adoption that have been raised by our community, customers and partners. We have been tracking concerns about the learning curve for adding barclamps, complexity of networking configuration and packaging into a single ISO.


