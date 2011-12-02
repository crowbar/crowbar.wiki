Welcome to the '''Crowbar project'''

The code and documentation is distributed under the Apache 2 license ([[http://www.apache.org/licenses/LICENSE-2.0.html]]).  Contributions back to the source are encouraged.  

* Just starting out?  The [[Getting-Started-(Newbie-Guide)]] is a good starting place.  (under development, please help!)
* For questions, please use the Crowbar listserv ([[https://lists.us.dell.com/mailman/listinfo/crowbar]]).
* For installation instructions, please see here: https://github.com/dellcloudedge/crowbar/wiki/Install-crowbar
* You might find the user's guide helpful in understanding the bigger picture. See pdf document [https://github.com/dellcloudedge/barclamp-crowbar/raw/master/crowbar_framework/public/crowbar_users_guide.pdf here]
* What's coming next?  Check the [[Roadmap]] page.

NOTE: CROWBAR 1.2 is now in Beta

Crowbar was developed by the Dell CloudEdge Solutions Team ([[http://dell.com/openstack]]) as a OpenStack installer ([[http://OpenStack.org]]) but has evolved as a much broader function tool.  It is a wrapper for Opscode Chef Server ([[http://opscode.com]])

We are trying to maintain videos to help new users (post links under [[Videos]]) and much of the design information about Crowbar has been published on Rob Hirschfeld's Blog ([[http://robhirschfeld.com/crowbar]]).

This wiki maintains information about the operation of Crowbar.  Documentation for users and deployment will be committed into the Git repo.  Intermediate updates are likely to surface in the wiki.

Please consult the [[release notes]] for known issues


To [[build Crowbar.ISO]] is the first step to creating your own copy of Crowbar, consult the readme ([[https://github.com/dellcloudedge/crowbar/blob/master/README.build]]) in the crowbar repos.  Some important notes about the build process:

* Build ''requires'' a component known as "sledgehammer" that is a CentOS based image for discovery.  This TFTPboot image does not change often and is not part of the normal build steps.  See [[Build Sledgehammer tar]] for details.
* Build process has been tested on Ubuntu 10.10
* To create new barclamps, read [[Barclamp: create & install steps]].  (only works on Crowbar 1.1 builds!)
* To package barclamps complete with their package caches for distribution, read [[Packaging Barclamps]].

We are working to make this wiki complete, please feel free to update content.
