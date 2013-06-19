The database is a foundation component for many OpenStack components. It acts as a repository for much of the data that makes OpenStack operate. OpenStack uses database abstraction to enable a number of database flavors to be used without the need to change the OpenStack component code. For the purpose of this document we will be using the branch of MySQL from [Percona](http://www.percona.com/). This branch of MySQL fixes a number of limitations associated with Oracle MySQL. These include:
 
* High-availability
* Data stability
* Performance
* Monitoring
* Management

Percona MySQL is deployed and configured on three or more nodes to form a database cluster. The following diagram shows a logical view of the deployed architecture:

![Image 07](http://farm8.staticflickr.com/7351/9082041461_f55b47d3f8_z.jpg)

This architectural arrangement has two levels of load-balancing, incoming SQL queries are first balanced on a per-session basis to the HAProxy load balancers in the second layer. This is achieved using a combination of [OSPF](http://en.wikipedia.org/wiki/Open_Shortest_Path_First) and [Quagga](http://www.nongnu.org/quagga/). The second stage load-balancing uses HAProxy to balance incoming SQL queries to the nodes in the third layer. The third layer is the MySQL node running on each server node.

There are other SQL solutions that we will be looking at but in the first instance we have focused on MySQL Percona. Other SQL products we will look into are:

* [MySQL Percona](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Database-Percona)
* MySQL Galera
* Postgres

