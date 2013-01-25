
Video: <a href="http://youtu.be/wtUNJfrHU1Q">http://youtu.be/wtUNJfrHU1Q</a>

## Attribute Driven Recipes (20 min)

Remove crowbar-isms from chef recipes and switch to parameterized recipes driven from barclamps

### Problem&nbsp;

Many of the crowbar chef recipes have crowbar specific or search specific references to attributes. This makes it hard to use existing public recipes for solutions. The focus on search and crowbar specific pieces also make it hard to fit to puppet modules.&nbsp;

### Justification&nbsp;

As puppet support is needed, the ability to define configuration as a collection of attributes without search or crowbar items will be more important. It would also be valuable to include public chef recipes faster into the system to keep up with new versions and security issues.&nbsp;

### Notes
* we will be moving to "attribute injection" to get the "crowbarisms" into the cookbooks instead of requireing them in the cookbooks
&nbsp;&nbsp; * they will be injected "per recipe"
&nbsp;&nbsp; * there will be an abstraction layer inside of Crowbar that does the correct injection based on the CMDB that you are using
&nbsp;&nbsp; * will be similar to what we do, but will be a cleaner abstraction
* we want the changes to be upstreamed into the community cookbooks
&nbsp;&nbsp; * this is a tricky w/ networking - Crowbar networking is important but creates changes in community code\
&nbsp;&nbsp; * upstreams need to be able to default to the existing
* we will still be using a lot of roles to join things together and controll run lists
* data injection method?&nbsp; published API?
&nbsp;&nbsp; * two aspects to what the CMDB's provide...
&nbsp;&nbsp; * 1) export of attributes
&nbsp;&nbsp; * 2) injecting of attribute data (facter/ohai) etc
&nbsp;&nbsp; * the goal is to define something that handles the injection process in a pluggable way
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * 3rd party tools can add data
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * we have not defined the API at this point, but we want something
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * likely to be an objective overload or child class
* different barclamps may need to be able to inject facts into the system
* will the design needs to accomodate both pull and pull
&nbsp;&nbsp; * the transform layer needs to drive it


