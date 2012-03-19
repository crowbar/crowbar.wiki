The Crowbar UI has an "offline" mode that can be used for testing and development when no Chef server is available as a back end.

To activate this mode, you must:

1. Set the =CHEF_ONLINE= configuration property to =false=
1. Populate the db directory with the cache =json= files (we keep a zip with the cache files in the test directory)

If the =db= directory is empty then Crowbar will _automatically_ create a set of cache files when it connects to any chef system. It will _not_ replace existing files.  This is a handy debugging tool because it allows developers to get a full system snapshot whenever all the files in db are deleted.

The cache files follow a simple naming pattern.  Prefixes of =node=, =role= and =databag= indicate the type of Chef object being stored.  The node name follows the prefix.

When data is edited in Offline mode, Crowbar will store the edited version int =tmp=.  To undo the edit, simply remove the object(s) in the =tmp= directory.  Crowbar always looks for updated objects in the tmp directory before returning the _original_ object from the =db= directory.  Only the last update is kept.

If the Chef models change then it is necessary to update the object cache in the =test= directory.

We have found this mode to be very helpful for UI development.  All the code to support this capability is in the model and should not be exposed in the controllers or views.  Please make sure that all Crowbar changes continue to work for this mode.