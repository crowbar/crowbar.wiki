editors: please use markdown!

<b>Video: </b><a href="http://youtu.be/eTSTLecNlGM"><b>http://youtu.be/eTSTLecNlGM</b></a>

## Network Models&nbsp;
Reduces need to upfront network configurations. More robust network configurations.

### Problem&nbsp;
The current network barclamp model for networks and addresses don't allow for modification after initial creation. This leads to quite a few customer usability it issues around changing values after installation. Or "You better have everything you might possibly need defined before you install the admin node."&nbsp;

### Justification&nbsp;
This will improve cutomer interaction around networking and installation process.&nbsp;

### Notes
software driven networking objective so that barclamps can create networks
network barclamp will have models so that we can create vlans, bridges, teams, switches, etc outside of the "network.json" stanza
we have to define the models for the network
we want to treat networking more as an API - CRUD for adding networking and nodes to networks
we want to barclamps to be able to add, reuse, leverage networks


For OpenStack, we are looking into using.&nbsp; This is a follow on feature with things to work out
The basic issue is around mode 6 networking.&nbsp; The server-side active-active GRAT arp gets lost in the bridge.&nbsp; This prevents traffic flow.&nbsp; There are RedHat and Ubuntu bugs on this listed as won't fix.
Bridges would still be supported.

