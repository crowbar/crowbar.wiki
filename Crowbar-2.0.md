OpenCrowbar is the community oriented project: Just about everything is here: https://github.com/opencrowbar/core

Crowbar 2 is an evolution of the framework to enable both initial (&agrave; la Crowbar 1.x) and continuous deployment.  The changes outlined below provide the foundation for upgrades and orchestration of complex deployments.  Creating this type of dynamic infrastructure is a journey, this is our next step.

## Want to participate?

In addition to the technical information on this page, please see the [[development]] page.

## Background

### Recent Pivot

See the [[Crowbar 2.0 FAQ]]

### Project Kickoff

We kicked off the Crowbar 2.0 refactoring with an open online briefing (http://crowbar.sync.in/crowbar2) and in-person design review (http://crowbar.sync.in/crowbar2-summit).

   * Main Etherpad: http://bit.ly/CB-Planning
   * Design Pre-Brief (Monday 2012/07/16): http://youtu.be/9OEAFvczCGo
   * Design Summit (Friday 2012/07/20):
      * Etherpad nodes: http://bit.ly/CB-Planning
      * Rob blog summary - http://wp.me/pF6d2-tZ

*   Intro (http://youtu.be/9OEAFvczCGo)
    *  Technical Background - http://crowbar.sync.in/crowbar2-core
*   Presentation Topics - http://crowbar.sync.in/crowbar2
    *  Network Models (http://youtu.be/eTSTLecNlGM) - http://crowbar.sync.in/crowbar2-network
    *  Online Mode (http://youtu.be/U05apbOqq0k) - http://crowbar.sync.in/crowbar2-online
    *  Pull From Source (http://youtu.be/Bo4V6Dax3LU)  - http://crowbar.sync.in/crowbar2-pullsource
    *  Heterogeneous Operating Systems (http://youtu.be/xL-2eefqH8s) - http://crowbar.sync.in/crowbar2-multi-os
    *  Attribute Driven Recipes (http://youtu.be/wtUNJfrHU1Q) - http://crowbar.sync.in/crowbar2-attributeconfig [[Crowbar2ChefIntegration]]
*   [The install process is currently being redesigned](http://crowbar.sync.in/install-design) too.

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