Crowbar 2.0 is a moderate refactoring of Crowbar planned for the month of August and September.

We will kick off the Crowbar 2.0 refactoring with an open online briefing (http://crowbar.sync.in/crowbar2) and follow-up invitation-only design review (http://crowbar.sync.in/crowbar2-summit).  To facilitate discussion, the Dell Crowbar team made the decision to limit the design review to 20 people with no remote access.  Invitations are strictly limited to technical contributors, contact Rob Hirschfeld if you believe you should be included. 

## Want to participate?  
1. Sign an individual or corporate collaborator [[license]].
1. Make sure you can complete the expert section of the [[Essex-Deploy-Day-Homework]] page.
1. Want edge access? See [[Crowbar 2 Build Instructions]].

## Design Meetings

* Upcoming Weekly Coordination Sessions
   * Audio & Screencast at https://join.me/dellcrowbar
   * Tues 7/26 Weekly Design Review @ 8am CDT (GMT -6)
   * Thurs 8/2 Weekly Sprint Coordination @ 8 am CDT (GMT -6)
* Sprint Tracking Pages
   * Sprint-0802: http://crowbar.sync.in/sprint0802
   * Sprint-0726: http://crowbar.sync.in/sprint0726
* Background Information
   * Main Etherpad: http://crowbar.sync.in/crowbar2 
   * Design Pre-Brief (Monday 7/16): http://youtu.be/9OEAFvczCGo
   * Design Summit (Friday 7/20): 
      * Etherpad nodes: http://crowbar.sync.in/crowbar2
      * Rob blog summary - http://wp.me/pF6d2-tZ

## Technical Background (new to Crowbar 2.0 work? Start here!)

### Design Review

1. Intro (http://youtu.be/9OEAFvczCGo)
   1. Technical Background - http://crowbar.sync.in/crowbar2-core
1. Presentation Topics - http://crowbar.sync.in/crowbar2 
   1. Network Models (http://youtu.be/eTSTLecNlGM) - http://crowbar.sync.in/crowbar2-network
   1. Online Mode (http://youtu.be/U05apbOqq0k) - http://crowbar.sync.in/crowbar2-online
   1. Pull From Source (http://youtu.be/Bo4V6Dax3LU)  - http://crowbar.sync.in/crowbar2-pullsource       
   1. Heterogeneous Operating Systems (http://youtu.be/xL-2eefqH8s) - http://crowbar.sync.in/crowbar2-multi-os
   1. Attribute Driven Recipes (http://youtu.be/wtUNJfrHU1Q) - http://crowbar.sync.in/crowbar2-attributeconfig

### Refactoring Objectives (from http://wp.me/pF6d2-sZ)

Our technical objective for Crowbar 2.0 is to simplify and streamline development efforts as the development and user community grows. We are seeking to:

1. simplify our use of Chef and eliminate Crowbar requirements in our Opscode Chef recipes.
   1. reduce the initial effort required to leverage Crowbar
   1. opens Crowbar to a broader audience (see Upstreaming)
1. provide heterogeneous / multiple operating system deployments. This enables:
   1. multiple versions of the same OS running for upgrades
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