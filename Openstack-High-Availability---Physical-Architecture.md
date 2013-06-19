The initial physical architecture is broken into controller node servers and compute node server. Depending on the scale of the OpenStack installation, some component clusters can be deployed on separate controllers to improve performance and reliability. In a large-scale deployment, we can separate the component clusters (such as the MySQL DB), onto separate physical hardware to improve performance. All cluster components can be deployed independently. The following diagram show a typical small OpenStack deployment where each controller node contains all the components. This deployment uses the minimum three controller nodes required by the logical architecture.

![Diagram 01](http://farm8.staticflickr.com/7382/9084262658_a81f9d808b_z.jpg)

The following diagram shows an architecture in which the MySQL component cluster is running on controller nodes separate from the other components. For large-scale deployments, the separation of the database becomes an important performance factor where the servers running the database may have physical hardware performance enhancements.

![Diagram 02](http://farm8.staticflickr.com/7293/9084262620_ac03339288_z.jpg)

As we can see, the physical architecture is not fixed and additional controller nodes can be added and component clusters can be separated into physical clusters to improve performance. This architectural approach is flexible and enables physical architectures to be tuned to a customer needs without the reinvestment in component redevelopment.
 
Physical compute nodes contain Nova components and Quantum L2, L3 and DHCP agents. The compute node is not highly available on its own and relies on the redeployment of the VM in the event of node server failure. At a network level the compute node has redundancy for networking, each compute node has a pair interfaces configured to use link aggregation, each interface plugged into a separate switch in the switch network layer. 
