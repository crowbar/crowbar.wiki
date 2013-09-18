## Question:  My Barclamp failed to deployed with an error "failed on "hostname"", what do I do? ##


You have applied a barclamp and it errored out.  To quote .. "Don't Panic".  This means that a node or multiple nodes did not complete successfully and until you know what happened you can't fix it.

1. How to find out what happened?
   1. The quickest way is to check the chef-client logs for that node.  
      1. Find the Error and resolve it.
   1. SSH onto the node and manually run chef-client
      1. SSH to the node that is having the issue.
      1.         Login and sudo to root "sudo -i".
      1.         Run  'ps axx | grep chef ' on the node.
      1.            You will see a couple of chef-client processes but no chef-client runs.
      1.            If you see a run tail it's log (/var/log/chef/client.log) and wait for it to finish. 
      1.         Run 'chef-client'
            1.            Watch the run and find the error. 
            1.            IF there is no error.  Move to the next node.  It is possible that the error was caused by a timing issue. With successive chef-client run's the machine will converge to a final configuration.
            1.            Resolve the error.
      1.        Run 'chef-client' again.
      1.           Keep running and resolving until a clean run occurs.
            1.       Do this for all nodes that have errors.
            1.       No re"apply" the barclamp

## Network Errors are the most common issues  ##

### Question: What do I do when the chef-client run stops at the network? ###

You applied a barclamp and the nodes network changed, but it did not finish the chef run.  This happens when the node's network is disrupted and the chef-client run looses connectivity.  
To Fix:

1. Verify the network settings on the node are correct
   1. Check the OS specific file/directory for the config
      1. If it is correct reboot the node.
      2. If it is not correct, fix the issue and reboot the node.
1. Once the node is back up rerun the "chef-client" and verify it completes successfully with no errors.
1. Now then the barclamp is probably spinning like crazy yet all nodes are not up and running with it applied. You will need to edit the proposal and set the value for 'committingto "false" and save the proposal.  You will not need to hit apply, though I do. 

##Question: My Proposal keeps going to queued, but all the nodes it is waiting for are ready? ##

This can be caused by several issues.  The most common cause is that there is a per-requisite that is missing. For example you decided to see what the Swift barclamp looked like and you created a proposal, but this was before the Keystone barclamp was created.  Even though the Keystone barclamp is applied now, the Swift barclamp is waiting for the one it was looking for.  
To Fix:

1.  De-queue the Swift Barclamp
1.  Delete the Proposal
1.  Create a new one, ensuring that the right proposal is selected. 
1.  Apply the proposal.

  