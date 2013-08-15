## Barclamp failed to deployed ##
You have applied a barclamp and it errored out.  to quote "Don't Panic".  This means that a node or multiple nodes did not complete successfully and until you know what happened you can't fix it.

1. How to find out what happened?
   1. Quickest way check the chef-client logs for that node.  
      1. find the Error and resolve it
   1. SSH onto the node and manually chef-client
      1. SSH to the node
      1.         Login and sudo to root "sudo -i"
      1.         do 'ps axx | grep chef '
      1.            you will see a couple of chef-client process but no chef-client runs
      1.            if you see a run tail it's log and wait for it to finish
      1.         do 'chef-client'
            1.            watch the run and find the error
            1.            IF there is no error.  Move to the next node.  It is possible to have no errors and it was a timing issue.
            1.            Resolve error
      1.        Run 'chef-client' again
      1.           Keep running and resolving until a clean run occurs.
            1.       Do this for all node that errored
            1.       No re"apply" the barclamp

## Network Errors are the most common issues  ##

You applied a barclamp and the nodes network changed, but it did not finish the chef run.  This happens when the node's network is disrupted and the chef-client run looses connectivity.  
To Fix:

1. Verify the network settings on the node are correct
   1. Check the OS specific file/directory for the config
      1. If it is correct reboot the node
      2. If it is not correct, fix it and reboot
2. Once the node is back up rerun the "chef-client" and verify it completes successfully.
3. Now then the barclamp is probably spinning like crazy yet all nodes are not up and running with it applied. You will need to edit the proposal and set the value for 'committingto "false" and save the proposal.  You will not need to hit apply, though I do. 
4. 
  