go to the crowbar admin machine and

update the file in the cookbook you want to change ``/opt/dell/chef/cookbooks/<cookbook_name>/path/to/file``

execute (as root): 
``knife cookbook upload <cookbook_name> -o /opt/dell/chef/cookbooks/``

This gets your changes into chef. now you have several options to apply it on a node:

* wait +/- 15 minutes for the next chef run on the node
* go to the node and run (as root) ``bluepill restart chef-client``
* run chef-client from a command line
* use the crowbar ui and apply a barclamp that is used on every node ( e.g. the ``dns`` barclamp)