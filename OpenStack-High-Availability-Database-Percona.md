## Percona MySQL server
Percona MySQL server is an enhanced, drop-in replacement for MySQL. Percona MySQL server provides a number of impressive features out of the box:

* Is free and open source
* Queries will run faster and more consistently
* You can consolidate servers on powerful hardware
* Sharding is delayed or avoided entirely
* Flexible and easy to use
* You can spend less time tuning and administering
* You can achieve higher uptime
* Troubleshooting does not require guesswork
* Solves many of the performance problems of MySQL
* Solves many of the data corruption issues associated with asynchronous replication
* Provide high-availability through clustering
* Provide a larger set of functionality than MySQL. (see Appendix B)

Percona MySQL server is a branch of MySQL with Galera. It is a free open source solution, offering performance, scalability and instrumentation. Self-tuning algorithms and support for extremely high-performance hardware make it a good fit for OpenStack requirements.

The Percona MySQL server performance has been benchmarked with good stability and performance results. Percona MySQL is focused on quality and uses [Six-Sigma](https://en.wikipedia.org/wiki/Six_Sigma)-like approach to quality resulting in the industry's most predictable response times and throughput. Standard MySQL suffers from complete lockups due to check-pointing and furious flushing to disk.

## Scalability
Vertical scalability and server consolidation is a reality with Percona MySql. A few years ago, MySQL could not scale past 4 CPU cores, and had a hard-coded limit of 100 disk operations per second. Today, Percona MySql scales to over 48 CPU cores - more than most commodity servers. And it can achieve hundreds of thousands of I/O operations per second on high-end solid-state hardware. 

## Instrumentation
Percona MySQL server delivers detailed query logging with per-query statistics about locking, I/O, and query plan. Performance and access counters per-table, per-index, per-user, and per-host.
Aggregated response time statistics for measuring performance, not just operation counts.

## MySQL Cluster
The database cluster is formed using a number of software and operating system components. Some of these components are shared with other services and software within the OpenStack software stack. The following lists the software components used to form the database cluster:

* XtraDB
* HAProxy
* Quagga
* Operating System

The above software components work together to form a database cluster. The cluster is presented as a single endpoint to OpenStack components. The following diagram shows how these components can be arranged to form a database cluster.

%diagram here
The XtraDB cluster is configured to run on a minimum of three nodes. This arrangement provides an enterprise level of resilience and ensures that a [split-brain](http://en.wikipedia.org/wiki/Split-brain_%28computing%29) situation will not occur. This does not mean that three nodes are the maximum number of nodes in the cluster - the user is free to add and configure additional nodes using Crowbar. 

Each of the nodes will act as a master within the multi-master database cluster. Data between the nodes is replicated synchronously to ensure no data loss in the event of a fault occurring. The following diagram shows three nodes with each node running a copy of MySQL XtraDB.

%diagram here

This configuration is not limited to three nodes - additional nodes can be added to the cluster but three will be the minimum. The cluster uses dynamic load-balancing to balance the incoming SQL requests to the MySQL nodes. This ensures that the cluster is fault-tolerant and highly-available. For more information, see the section in this document on dynamic load-balancing. 

## Database Barclamp
Crowbar is used to perform the deployment of the Percona MySQL database cluster. The requirements, packages, and configuration to stand up the MySQL database cluster are described by the barclamp; this barclamp is used by Crowbar as input during deployment process.

The deployment of a Percona MySQL database cluster requires the development and integration with the existing Crowbar barclamp. This new functionality will define the components, packages, and configuration to be applied to a node to enable three or more node to become a database cluster. 
The barclamp can be deployed with other barclamp clusters on the same node in a shared hardware model as outlined in the system diagram. 

For the database cluster to operate as designed, it requires a minimum of three nodes. The install of three or more nodes is more complex than a single node install; there are some differences between the install for the first node in the cluster and any subsequent nodes. As a node joins the cluster, the configuration of the load balance requires updating. The following diagram outlines a high level view of a MySQL node install:  

%diagram here

