Author = Keith Tobin Keith_Tobin@dell.com

In this document we set out the high-level architecture and the architectural requirements for a high-availability implementation of OpenStack Nova. This document does not address the physical hardware, management, operations, or the swift object storage. It does not focus on the details of implementation of the architecture presented as these will be covered in separate documents and delivered as part of an agile approach. The document will be delivered using an agile methodology and contain just enough information to enable the development teams to start sprint planning. As the development cycle matures, each section in the document will be fleshed further out. This approach enables the development and infrastructure teams’ pipelines to start being filled. At a high level, the following is a list of focus areas:

* Stage 1 - Database high-availability
* Stage 2 - Keystone high-availability
* Stage 3 - Glance high-availability
* Stage 4 - Openstack Networking high-availability
* Stage 5 – Compute (Nova)
* Stage 6 – Dashboard (Horizon)
* Stage 7 – Hardware

The architecture is designed to be modular and addresses the issues of high-availability and scale across the entire Nova platform using a combination of software, hardware and configuration. The scopes of the architectural requirements are narrow and enterprise focused. We do not attempt to deliver “Amazon-scale” architecture but focus primarily on an architecture that is in alignment with the requirements of small, medium and large enterprises. 

The reader of this document is assumes to be familiar with OpenStack components such as Nova, Cinder, Glance, Quantum, etc. References to OpenStack components, systems and structures are used extensively throughout the document. Further reading is available through links in the References section of this document.

The initial version of this document is primarily focused on the Grizzly release of OpenStack, but also takes into account the direction of the community’s long-term roadmap as it moves towards the Havana release and beyond. 

Many of the architectural designs presented in this document are in alignment with suggested architecture designs contained in the OpenStack High-Availability Guide and also best practices with in the IT industry today.

[Physical Architecture](https://github.com/crowbar/crowbar/wiki/Openstack-High-Availability---Physical-Architecture)

[Logical Architecture](https://github.com/crowbar/crowbar/wiki/Openstack-High-Availability-Logical-Architecture)

[Dashboard (Horizon)](https://github.com/crowbar/crowbar/wiki/Openstack-High-Availability-Dashboard-Horizon)

[Image Service (Glance)](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Image-Service-Glance)

[Identity service (Keystone)](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Identity-Service---Keystone)

[Networking (Quantum)](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Networking---Quantum)

[Compute (Nova)](https://github.com/crowbar/crowbar/wiki/Openstack-High-Availability-Compute---Nova)

[RabbitMQ](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-RabbitMQ)

[Database](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Database)

[Load Balancer](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Load-Balancer)

[Deployment Barclamps](https://github.com/crowbar/crowbar/wiki/OpenStack-High-Availability-Deployment-Barclamps)