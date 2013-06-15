Keystone is the identity service used by OpenStack for authentication and high-level authorization. It supports token-based authentication and user-service authorization. It has the ability to use external services authentication and authorization such as oAuth, SAML and OpenID. The main interaction point with Keystone is through the Keystone API. 

To make the Keystone API resilient and offer an enterprise level of high-availability, keystone is installed on three or more server nodes. These nodes are placed behind the system load-balancer to balance incoming authentication and authorization requests.

There are three or more fault-zones within the system architecture design. This is outlined later in the document. At a minimum, each node running keystone will be placed in a separate fault-zone to increase resilience and to meet the high-availability requirements. 

Each node running keystone is placed behind the system load-balancer (see the [load balancer](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Load-Balancer) section for more information). The incoming HTTP requests are evenly distributed to all nodes in the keystone cluster using the round-robin algorithm. The load-balancer will monitor the availability of both the software and hardware of each node running in the keystone cluster. In the event of hardware or software failure, the failed node is removed from the group of nodes available to the load-balancer. No further HTTP requests will be sent to the failed node until it recovers. The other nodes in the cluster will continue receiving and processing HTTP requests

Keystone can be back-ended by a number of providers such as AD, LDAP, etc. In this architecture we are focusing on providing integration with the following two providers:

* Native out-of-the-box MySQL
* Active Directory

Keystone uses a MySQL database to store persistent data. In this architecture, to ensure high-availability and resilience, Keystone will be using the Percona MySQL deployment outlined in the [Database](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Database) section. 

The resilience and high-availability of Active Directory when used as a Keystone backend is outside the scope of this document. But where the AD instance itself is resilient and highly-available, the design presented here is such that the complete integrated solution of Keystone and AD will meet all the requirements for resilience and high-availability. An important factor in maintain resilience and high availability is inter-connect between AD and Keystone. This inter-connect must also be resilient and highly available.
