[[Pebbles]] is the first build of [[Crowbar]] that will support Openstack Grizzly.  For now, we plan on supporting automated deployment of the following Openstack components:

 * Keystone in a standalone configuration
 * Openstack Networking running in flat or GRE modes.  Tenant VLAN may be added later.  [[Openstack Networking in Pebbles]] has more in-depth discussion of how each of these modes will work in Crowbar.
 * Swift using Keystone authentication.
 * Cinder
 * Glance using either native or Swift backing stores.
 * Nova using Openstack Networking and Cinder.  The old nova-network code will be available but not supported.
 * Horizon using NoVNC for console access.

Right now, we are using mysql as the backing database for all these services, but we plan on allowing Postgres as an option.