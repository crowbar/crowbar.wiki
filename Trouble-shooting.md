## Barclamp failed to deployed
* You have applied a barclamp and it errored out.  to quote > Don't Panic > 
  * This means that a node or multiple nodes did not complete successfully and until you know what happened you can't fix it.
How to find out what happened?
   *  Quickest way check the chef-client logs for that node
   *  SSH onto the node and manually chef-client
      1 SSH to the node
      1 Login and sudo to root "sudo -i"
      1 do 'ps axx | grep chef '
         1 you will see a couple of chef-client process but no chef-client runs
         1 if you see a run tail it's log and wait for it to finish
      1 do 'chef-client'  
