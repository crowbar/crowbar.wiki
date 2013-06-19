Dynamic load-balancing is provided by HAProxy load-balancers running on each node. This approach improves throughput and provides high-availability through resilience, and eliminates single point of failure within the HT-Proxy load-balancer layer. Hot standby load-balancing architectures become a single point of failure and a performance bottleneck.

![Image 11](http://farm8.staticflickr.com/7283/9082041685_7e7d313220_o.jpg)

The above diagram shows HAProxy configured in a typical hot-standby architecture where one load-balancer is active and the other is standing by to take over the active load-balancer’s workload in the event of failure. 

This approach is simple in operation, but there is a single point of failure and in a fault situation it can take some time to switch over to the standby. In this configuration, the active load-balancer also becomes a single point where all traffic passes through and can quickly become a bottleneck. 

Dynamic load balancing solves the problems associated with the above architecture. It involves the use of OSPF in the network switch layer to create equal load-balanced paths to the HAProxy load-balancers running in each node. In the diagram below, we can see there are two nodes, each node has the Quagga service running. Quagga acts as an OSPF router for the node. OSPF in both the switches and Quagga routers setups provide multiple and equal load-balanced paths for the traffic

![Image 12](http://farm6.staticflickr.com/5542/9084262710_003094307e_o.jpg)

Each node has two network interfaces – one to each of the switches - giving a level of redundancy to the node’s connection to the network. In the event of failure of an interface, the remaining interface will carry the traffic.

