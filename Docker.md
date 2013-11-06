## Docker Support - http://docker.github.io/

### Crowbar 1.x - Roxy - OpenStack Havana

**WARNING**: For now, Docker can only run on the same node as the Glance server. How? The nova-multi-compute-docker role must be deployed on the glance server.  Why?  No code in the nova docker driver to login to the registry server or munge image names properly to create a running container on a separate host.

**PATCH**: https://bugs.launchpad.net/nova/+bug/1248387 fixes the above.  Adds config option to /etc/nova/nova.conf  docker_registry_ip='127.0.0.1'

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
 * "docker import"s the Docker images listed in the /crowbar/barclamps/glance/crowbar.yml file.  
 * Feel free to edit that file before you build Crowbar to include your favorite Docker images by default.

* Neutron Install:
 * Be sure to setup Neutron with Linux Bridge support - NOT OVS, aka OpenVSwitch

* Nova install:
 * Enables Docker support in Nova

You can now deploy Docker containers via the Nova Dashboard.

### Adding your own Docker images to the registry

As above, you can have the Crowbar build process get your images and have Crowbar import them into the registry during Glance install-time by including them in barclamp-glance's crowbar.yml file.

You can also log into the Glance box and download and import your own images into the docker registry with `docker import` and then tag them with `docker tag` to make them available in Glance.  See `docker images` for the name of the tag to add to your images.  The exact syntax will change with the location of your registry.