See all, [[Barclamp List]]

//This is a Creole document//

## Overview

This barclamp deploys Openstack Swift.
Here are a few quick notes about what's required:
A few quick tidbits and a warning:

1. Swift storage nodes will use all available disks (other than the first one /dev/sda) on a node.  To install swift you need to have your storage nodes w/ at least 2 disks
1. Swift uses the ‘storage’ and ‘public’ networks. The proxy nodes communicate with the storage nodes over the  ‘storage’ network. By default it uses vlan 200. If this network is not functional, setup will fail
1. You need to have at least as many storage nodes as zones (the defaults are currently setup for easy testing w/ just 2 storage nodes)
1. The default disk <-> zone mapping is pretty rudimentary, and uses a simple round robin scheme… 
1. If you choose to use keystone authentication, you must first install keystone and its dependencies
1. Swift-proxy and swift-proxy-acct are almost the same, with the distinction that swift-proxy-acct has swauth account management enabled. You probably want the –acct if you’re deploying w/ swauth

Once you’ve ensured the above is ok, just create a proposal for swift, choose your nodes and have at it ;)
All that said, I’m chasing an issue where you need to run a few chef-client runs manually on the storage nodes, then the proxy nodes to get the deployment to a full working state. Should be fixed shortly.




## Roles

   * swift-proxy, swift-proxy-acct - The swift proxy. The -acct variant enables swauth account management api
   * swift-storage - a role which deploys the account, container and object servers on the system, using all the available disks
   * swift-ring-compute - only a single node should have this role. It's responsible for find all the disks in all swift-storage nodes and creating/updating the 3 rings for the cluster.


## Scripts



## Parameters

The barclamp has the following parameters:

| **Name** | **Default** | **Description** |
|----------|-------------|-----------------|
| start_up_delay | 30 | A number in seconds that the chef recipe should wait to let the networks settle. |


## Operations


## Useful Commands and Information



## Limitations and/or Futures

