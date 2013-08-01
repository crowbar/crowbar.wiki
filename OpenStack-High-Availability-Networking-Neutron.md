Neutron is responsible for providing the OpenStack tenants with networking capabilities. Neutron achieves this by creating a Neutron API which abstracts the underlying network. In the following architecture, we use the OVS (Open vSwitch) plugin to provide the physical network implementation of quantum networking. 

![Image 04](http://farm4.staticflickr.com/3756/9082041549_07143a9637_z.jpg)

This architecture employs an active/active configuration for the Neutron servers. The Neutron server component is installed on three or more server nodes. This arrangement provides an enterprise level of resilience and ensures that a split-brain situation will not occur. The Neutron server components are placed behind the system load-balancer to balance incoming HTTP requests. In the event of a failed node, the load-balancer will remove the node from its list of nodes available to handle requests and incoming HTTP requests will be distributed between the remaining nodes.

![Image 05](http://farm4.staticflickr.com/3739/9084262566_5ffae563d5_z.jpg)

The Neutron server nodes will use the system Database outlined in this document. This Percona MySQL database is resilient and highly available, and meets the requirements outlined.

Previous versions of OpenStack Networking (formerly known as Quantum) had single point of failure where the agents were only deployable on a single network node. This architecture takes advantage of new functionality available in OpenStack Grizzly by deploying the L2, L3 and DHCP networking agents to each compute node. This has the advantage of enabling the Neutron scheduler to schedule a new node to act as the L2, L3 and DHCP agents for the tenant network in the event of a failure. The following agents are run on each Compute node.

* L2 agent.
* L3 Agent.
* DHCP Agent.

These agents provide L2, L3 and DHCP services for the tenant networks. When a new tenant network is created, the Neutron scheduler select which node and its L2, L3 and DHCP agents will be used to supply networking services to the tenant network. In the event of a failed node, the tenant networking will be rescheduled on one of the remaining available node in the Compute cluster. At a tenant networking level this is still a single point of failure, but is somewhat mitigated by the fact that the tenant networking and VM can be rescheduled on one or the remaining node in the Compute cluster.

## Neutron Scheduler
The Neutron scheduler components are run on three or more controller nodes to increase the overall resilience of the component cluster. This scheduler-cluster will determine which of the compute node L2, L3 and DHCP agents will be responsible for creating and running the tenant network. The Neutron scheduler component running on each controller node has the flexibility to join or leave the cluster.

