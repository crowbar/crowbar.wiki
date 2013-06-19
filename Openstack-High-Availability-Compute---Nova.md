Compute nodes are the workhorse of OpenStack. Compute is the component that supports the hypervisor and is responsible for running the users’ VMs. Many of the previous components outlined in this document have been clustered in some form to provide high-availability. Compute is by default a cluster of Compute server nodes. Each node by itself is a single point of failure, but in the event of a node failing the workload is restarted on another node in the cluster. 

The Compute nodes use remote ISCSI storage for VM ephemeral volumes. The advantage of storing the ephemeral volume on remote storage is that when a Compute node failure occurs, the VMs can be restarted on other available Compute nodes in the cluster. 

![Image 06](http://farm4.staticflickr.com/3739/9084262566_5ffae563d5_z.jpg)
