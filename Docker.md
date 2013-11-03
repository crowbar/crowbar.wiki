## Docker Support - http://docker.github.io/

### Crowbar 1.x - Roxy - OpenStack Havana

#### Requirements
1. Until accepted, these are the pull requests implementing Docker support in Crowbar Roxy
 1. https://github.com/crowbar/barclamp-glance/pull/144
 1. https://github.com/crowbar/barclamp-nova/pull/247
1. Neutron OVS is NOT supported.  Only Neutron linux bridge mode.
1. Ubuntu 12.04.3 for build, admin and deploy machines.
1. unzip installed on your build box.

#### Important Notes

With current pull requests in place, Crowbar admin servers built from release/roxy/openstack-os-build will enable Docker support in OpenStack Nova and Glance

* Glance install:
 * sets up a private Docker registry
 * "docker run"s the registry on the glance node
 * "docker import"s the Docker images listed in the /crowbar/barclamps/glance/crowbar.yml file.  Feel free to edit that file before you build Crowbar to include your favorite Docker images by default.

* Neutron Install:
 * Be sure to setup Neutron with Linux Bridge support - NOT OVS, aka OpenVSwitch

* Nova install:
 * Enables Docker support in Nova

You can now deploy Docker containers via the Nova Dashboard.

