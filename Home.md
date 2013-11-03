## What is Crowbar?

Crowbar is a platform for server provisioning and deployment from bare metal.

Crowbar currently supports deploying Openstack or Hadoop clusters.

###Features
* server discovery
* firmware upgrades
* operating system installation via [PXE Boot](http://en.wikipedia.org/wiki/Preboot_Execution_Environment). 
* application deployment via [Chef](http://www.opscode.com/chef/).

Crowbar was originally developed by the Dell CloudEdge Solutions Team as an [OpenStack](http://OpenStack.org) installer.

Please contribute to the content of this wiki!

###Current Release
The release currently under development is [[Roxy]], which will be the base of our next [[Openstack Havana]] and [[Cloudera Hadoop]] solutions.  It is based on the Crowbar 1.x codebase.

## News & Events
* Development Activity
    * Crowbar 2.0 is in active development on the trunk ('master') branch
       * Crowbar 2.0 is a major architectural overhaul and rewrite of Crowbar 1.0
       * See the [[Crowbar 2.0]] page for community collaboration info and Crowbar 2.0 background and design
       * See our [[development]] page for more information.
    * Crowbar 1.0
       * OpenStack
          * Our latest stable release is Mesa 1.6 (release/mesa-1.6/master on github).
             * Mesa 1.6 deploys the 2013.1.1 Grizzly version of OpenStack.
          * We also have a very active community branch called pebbles (release/pebbles/master on github).
             * Pebbles deploys the 2013.1.2 Grizzly version of OpenStack.
             * Pebbles contains more features than Mesa 1.6, but is less stable because it is in active development.
          * The next upcoming release is Mesa 1.6.1 (release/mesa-1.6.1/master on github)
             * Mesa 1.6.1 will deploy the 2013.1.2 or 2013.1.3 Grizzly version of OpenStack based upon availability.
             * Mesa 1.6.1 is in active development
           * release/roxy/master is our working branch for OpenStack Havana releases.  It's under heavy development right now.
             * The roxy branch now supports [[Docker]]!
       * Hadoop
          * The latest stable relesase is Hadoop 2.3 (this is the release/hadoop-2.3/master branch on github at the hadoop-2.3-Release tag)
          * pebbles is also the community branch for Hadoop (release/pebbles/master on github).
          * The next upcoming release is Hadoop 2.3.1 (this is the release/hadoop-2.3/master branch on github)
* Crowbar [[in the news]] Page Added!  Please help us maintain.
* [Rob Hirschfeld's blog](http://robhirschfeld.com/crowbar)

## Community Support and Contacts

* [[Core Team Members]] - a list of core contributors and committers.
* [Crowbar Mailing List](https://lists.us.dell.com/mailman/listinfo/crowbar)
* We have an [[IRC channel]].  And it is logged and searchable: [IRC log](http://opencrowbar.org/irc/)
* Don't be shy to contact your Dell representative and ask about Crowbar!
* You are very welcome to help out with [[development]].

## Downloads

* [Rob Hirschfeld's Builds](http://crowbar.zehicle.com)
* [Torrents of Recent and Release Builds](http://opencrowbar.org/torrent/)
* [The source code](https://github.com/crowbar) is of course available here on github; see the [[development]] page for how to use it.

## Documentation

* [[User documentation]]
* The [[development]] page contains documentation for developers.
* We make [[cool videos|Videos]] to get you up to speed quickly.
* Trouble-Shooting page [[trouble-shooting]] - Started up with common questions

## License

See [[license]] and [[licenses for components]] for details.