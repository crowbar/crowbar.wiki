## Barclamp failed to deployed
* You have applied a barclamp and it errored out.  to quote "Don't Panic"
  * This means that a node or multiple nodes did not complete successfully and until you know what happened you can't fix it.
How to find out what happened?
   *  Quickest way check the chef-client logs for that node.  
      * find the Error and resolve it.
   *  SSH onto the node and manually chef-client
      * SSH to the node
      * Login and sudo to root "sudo -i"
      * do 'ps axx | grep chef '
         * you will see a couple of chef-client process but no chef-client runs
         * if you see a run tail it's log and wait for it to finish
      * do 'chef-client'
         * watch the run and find the error
         * IF there is no error.  Move to the next node.  It is possible to have no errors and it was a timing issue.
         * Resolve error
     * Run 'chef-client' again
        * Keep running and resolving until a clean run occurs.
    * Do this for all node that errored
    * No re"apply" the barclamp  