## Barclamp failed to deployed
* You have applied a barclamp and it errored out.  to quote > Don't Panic > 
  * This means that a node or multiple nodes did not complete successfully and until you know what happened you can't fix it.
How to find out what happened?
   *  Quickest way check the chef-client logs for that node
   *  SSH onto the node and manually chef-client
      * SSH to the node
      * Login and sudo to root "sudo -i"
      * do 'ps axx | grep chef '
         * you will see a couple of chef-client process but no chef-client runs
         * if you see a run tail it's log and wait for it to finish
      * do 'chef-client'  
