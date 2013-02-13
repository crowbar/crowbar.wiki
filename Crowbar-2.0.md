Crowbar 2 is an evolution of the framework to enable both initial (&agrave; la Crowbar 1.x) and continuous deployment.  The changes outlined below provide the foundation for upgrades and orchestration of complex deployments.  Creating this type of dynamic infrastructure is a journey, this is our next step.

## Background 
We kicked off the Crowbar 2.0 refactoring with an open online briefing (http://crowbar.sync.in/crowbar2) an in-person design review (http://crowbar.sync.in/crowbar2-summit).  

_New to Crowbar 2.0 work? Start at the Technical Background_

## Want to participate?  
1. Sign an individual or corporate collaborator [[license]].
1. Want edge access? See [[Crowbar 2 Build Instructions]].
1. We're on IRC (Freenet) on the #crowbar channel ([see here for a real-time view as well as historical logs](http://crowbar.newgoliath.com/irc/#home))

## Design Meetings

 * For details on the meetings please see the community calendar (details on the [[development]] page).
 * These design meetings are orthogonal to the sprint planning meetings, for which notes and outcomes are also available (again, see the [[development]] page for more info).

<table>
<tr>
  <th>Week</th>
  <th>Topic</th>
  <th>Planning Recording</th>
  <th>Design Recording</th>
</tr>
<tr>
  <td> 2013/01/31 </td>
  <td> [[sprint 2013-01-31]] </td>
  <td> [[Planning (audio issues)|http://youtu.be/mVl5NPaiStA]] [[Backlog Review|http://youtu.be/ucw-6ULFGac]] </td>
  <td> [[OBS + API|http://youtu.be/L-hGsBSCzKA]] [[Obj Model|http://www.youtube.com/watch?v=fZQ7bvzUb0o]]  </td>
</tr>
<tr>
  <td> 2013/01/17 </td>
  <td> [[sprint 2013-01-17]] </td>
  <td> [[http://youtu.be/H2xbSXu4C7w]] </td>
  <td> [[http://youtu.be/Tf09cntmj40]] [[http://youtu.be/YeSaOcqOkAI]] </td>
</tr>
<tr>
  <td> 2013/01/03 </td>
  <td> [[sprint 2013-01-03]] [[bit.ly|http://bit.ly/cb-sprint03Jan12]] </td>
  <td> [[http://youtu.be/EbQlNArbF2c]] </td>
  <td> Engines: [[http://youtu.be/yWvJ9pSgSyM]], CMDB: [[http://youtu.be/QlMuhgG79Co]] and UI Review: [[http://youtu.be/t83pf8CFiFI]] </td>
</tr>
<tr>
  <td> 2012/12/20 </td>
  <td> [[sprint 2012-12-20]] [[bit.ly|http://bit.ly/cb-sprint1220]] </td>
  <td> [[http://youtu.be/PAXW35e3ApM]] </td>
  <td> scheduled for 1/9/13 </td>
</tr>
<tr>
  <td> 2012/12/06 </td>
  <td> [[sprint 2012-12-06]] [[bit.ly|http://bit.ly/cb-sprint1206]] </td>
  <td> not recorded </td>
  <td> [[http://youtu.be/Fdi6xD15TDU]] </td>
</tr>
<tr>
<tr>
  <td> 2012/11/18 </td>
  <td> [[sprint 2012-11-18]] [[bit.ly|http://bit.ly/cb-sprint1118]] </td>
  <td> not recorded, Excellent Notes </td>
  <td> no meeting </td>
</tr>
<tr>
<tr>
  <td> 2012/11/01 </td>
  <td> [[sprint 2012-11-01]] [[bit.ly|http://bit.ly/cb-sprint1011]] </td>
  <td> not recorded </td>
  <td> last short sprint </td>
</tr>
<tr>
<tr>
  <td> 2012/10/25 </td>
  <td> [[sprint 2012-10-25]] [[bit.ly|http://bit.ly/cb-sprint1025]] </td>
  <td> [[http://youtu.be/Qbm95BdP4cU]] </td>
  <td> BDD Training </td>
</tr>
<tr>
  <td> 2012/10/11 </td>
  <td> [[bit.ly|http://bit.ly/cb-sprint1011]] </td>
  <td> [[http://youtu.be/Oh0zAj5Hjn8]] </td>
  <td> In Person [[http://crowbar.sync.in/OpenStackFall12Summit]] </td>
  <td> At the OpenStack Summit </td>
</tr>
<tr>
  <td> 2012/10/04 </td>
  <td> [[sprint 2012-10-04]] [[bit.ly|http://bit.ly/cb-sprint1004]] </td>
  <td> Not recorded, Excellent Notes! </td>
  <td> [[http://youtu.be/Sh-sKSgfipY]] </td>
  <td> - </td>
</tr>
<tr>
  <td> 2012/09/27 </td>
  <td> [[sprint 2012-09-27]] [[bit.ly|http://bit.ly/cb-sprint0927]] </td>
  <td> [[http://youtu.be/DJ0Lv8RMPIE]] </td>
  <td> cancelled </td>
  <td> [[http://crowbar.sync.in/OpenStackFall12Summit]] </td>
</tr>
<tr>
  <td> 2012/09/20 </td>
  <td> [[sprint 2012-09-20]] [[bit.ly|http://bit.ly/cb-sprint0920]] </td>
  <td> not recorded </td>
  <td> [[http://youtu.be/xRhdwXJ2QDg]] </td>
  <td> [[http://crowbar.sync.in/OpenStackFall12Summit]] </td>
</tr>
<tr>
  <td> 2012/09/13 </td>
  <td> [[sprint 2012-09-13]] [[bit.ly|http://bit.ly/cb-sprint0913]] </td>
  <td> [[http://youtu.be/vTT9gZK74Wo]] </td>
  <td> [[http://youtu.be/Gnty_brR_k0]] </td>
  <td> - </td>
</tr>
<tr>
  <td> 2012/09/06 </td>
  <td> [[sprint 2012-09-06]] [[bit.ly|http://bit.ly/cb-sprint0906]] </td>
  <td> [[http://youtu.be/XCBRZwKeBTI]] </td>
  <td> [[http://youtu.be/KcljrDZCg2U]] (poor audio) </td>
  <td> [[https://github.com/crowbar/crowbar/wiki/Dev-tool-build]] </td>
</tr>
<tr>
  <td> 2012/08/30 </td>
  <td> [[sprint 2012-08-30]] [[bit.ly|http://bit.ly/cb-sprint0830]] </td>
  <td> [[http://youtu.be/fNVS6sXpF6k]]</td>
  <td> [[http://youtu.be/3g-OJFRtD3M]] </td>
  <td> [[https://github.com/crowbar/crowbar/wiki/license]] </td>
</tr>
<tr>
  <td> 2012/08/23 </td>
  <td> [[sprint 2012-08-23]] [[bit.ly|http://bit.ly/cb-sprint0823]] </td>
  <td> [[http://youtu.be/fD58583D5no]] </td>
  <td> [[http://youtu.be/0rJuWBe9HfI]] </td>
  <td> [[http://crowbar.sync.in/8]], [[http://crowbar.sync.in/crowbar2API]] </td>
</tr>
<tr>
  <td> 2012/08/16 </td>
  <td> [[sprint 2012-08-16]] [[bit.ly|http://bit.ly/cb-sprint0816]] </td>
  <td> [[http://youtu.be/r-AzpnKD22Q]] </td>
  <td> not recorded </td>
  <td> - </td>
</tr>
<tr>
  <td> 2012/08/09 </td>
  <td> [[sprint 2012-08-09]] [[bit.ly|http://bit.ly/cb-sprint0809]] </td>
  <td> [[http://youtu.be/plF0gAzl-8E]] </td>
  <td> [[http://youtu.be/TH1cesbdVkU]] </td>
  <td> - </td>
</tr>
<tr>
  <td> 2012/08/02 </td>
  <td> [[sprint 2012-08-02]] [[bit.ly|http://bit.ly/cb-sprint0802]] </td>
  <td> not recorded </td>
  <td> [[http://youtu.be/ccxJmkqxFYw]]</td>
  <td> - </td>
</tr>
<tr>
  <td> 2012/07/26 </td>
  <td> [[sprint 2012-07-26]] [[bit.ly|http://bit.ly/CB-Sprint0726]] </td>
  <td> not recorded </td>
  <td> not recorded </td>
  <td> - </td>
</tr>
</table>

* Background Information
   * Main Etherpad: http://bit.ly/CB-Planning
   * Design Pre-Brief (Monday 7/16): http://youtu.be/9OEAFvczCGo
   * Design Summit (Friday 7/20): 
      * Etherpad nodes: http://bit.ly/CB-Planning
      * Rob blog summary - http://wp.me/pF6d2-tZ

## Technical Background (new to Crowbar 2.0 work? Start here!)

### Design Review

1.  Intro (http://youtu.be/9OEAFvczCGo)
    1. Technical Background - http://crowbar.sync.in/crowbar2-core
1.  Presentation Topics - http://crowbar.sync.in/crowbar2
    1. Network Models (http://youtu.be/eTSTLecNlGM) - http://crowbar.sync.in/crowbar2-network
    1. Online Mode (http://youtu.be/U05apbOqq0k) - http://crowbar.sync.in/crowbar2-online
    1. Pull From Source (http://youtu.be/Bo4V6Dax3LU)  - http://crowbar.sync.in/crowbar2-pullsource       
    1. Heterogeneous Operating Systems (http://youtu.be/xL-2eefqH8s) - http://crowbar.sync.in/crowbar2-multi-os
    1. Attribute Driven Recipes (http://youtu.be/wtUNJfrHU1Q) - http://crowbar.sync.in/crowbar2-attributeconfig
1.  [The install process is currently being redesigned](http://crowbar.sync.in/install-design) too.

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