# Openstack Essex VMware Install

## Objective

This page is designed to help users who want to run a complete OpenStack environment in a virtualized environment (VMware Workstatation 8 target) for pilot, testing or development.

** THIS CONFIGURATION IS PRELIMINARY! **

Please update as needed!

Watch the Crowbar Overview video and Essex Install video

New Video showing setup: http://www.youtube.com/watch?v=JTrtVU0f9ek

## Special VMWare config needed

The virtual machines that OpenStackis being deployed to need to have the setting

`vcpu.hotadd = FALSE`

added to their configuration files (*.vmx) Without this setting, libvirt will hang. You can do this with a text editor. This change should be made before PXE booting them.

## Network Configuration for VMs that are host addressable and have internet access

The following steps MUST be run before you install Crowbar.

Information you need from your system:

    VMware NAT Gateway: 192.168.[subnet].1
    VMware NAT DHCP Range: 192.168.[subnet].128 - 255
    Host IP on NAT network: 192.168.[subnet].2

<table>
<tr><th>configuration <th>	network.json key 	<th>default value <th>	updated value <th>	comments
<tr><td>Network Mode<td> 	attributes\network\mode<td> 	single 	<td>dual<td> 	determines the conduit map

<tr><td>Public Network vlan<td> 	attributes\networks\public\vlan<td> 	true<td> 	false<td> 	turn off vlan for public

<tr><td>Public Network subnet<td> 	attributes\networks\public\subnet<td> 	192.168.122.0<td> 	192.168.[subnet].0<td> 	move to NAT

<tr><td>Public Network broadcast<td> 	attributes\networks\public\broadcast<td> 	192.168.122.255<td> 	192.168.[subnet].255<td> 	move to NAT

<tr><td>Public Network router(gateway)<td> 	attributes\networks\public\router<td> 	192.168.122.2<td> 	192.168.[subnet].1<td> 	move to NAT

<tr><td>Public Network host<td> 	attributes\networks\public\ranges\host<td> 	{ "start": "192.168.122.3", "end": "192.168.122.49" },<td> 	{ "start": "192.168.[subnet].3", "end": "192.168.[subnet].25" },<td> 	Lowest free block from NAT

<tr><td>Public Network dhcp<td> 	attributes\networks\public\ranges\dhcp<td> 	{ "start": "192.168.122.50", "end": "192.168.122.127" },<td> 	{ "start": "192.168.[subnet].26", "end": "192.168.[subnet].49" },<td> 	move to NAT

<tr><td>Nova Floating vlan<td> 	attributes\networks\nova_floating\vlan<td> 	true<td> 	false<td> 	all NAT to route traffic

<tr><td>Nova Floating subnet<td> 	attributes\networks\nova_floating\subet<td> 	192.168.122.0<td> 	192.168.[subnet].0<td> 	move to NAT

<tr><td>Nova Floating broadcast<td> 	attributes\networks\nova_floating\broadcast<td> 	192.168.122.255<td> 	192.168.[subnet].255<td> 	move to NAT

<tr><td>Nova Floating host<td> 	attributes\networks\nova_floating\ranges\host<td> 	{ "start": "192.168.122.3", "end": "192.168.122.49" },<td> 	{ "start": "192.168.[subnet].3", "end": "192.168.[subnet].25" },<td> 	Lowest free block from NAT

<tr><td>Nova Floating dhcp<td> 	attributes\networks\nova_floating\ranges\dhcp<td> 	{ "start": "192.168.122.50", "end": "192.168.122.127" },<td> 	{ "start": "192.168.[subnet].26", "end": "192.168.[subnet].49" },<td> 	move to NAT

</table>


The new configuration will have the following blocks defined from the NAT subnet:

    .1 = NAT router
    .2 = Host IP
    .3-.25 = Available Static Host IPs for Crowbar
    .26-.49 = Public DHCP addresses (not used)
    .50-64 = unused range
    .65-.126 = Nova Floating IP Allocation
    .127 = Broadcast

The following configuration is required for host & outbound access from the VMs.

1.    Open VMware Virtual Network Editor and record values:
 1.        Record the subnet for this environment 
    E.g. 192.168.47.0/24
 1.        Record the gateway address for this NAT E.g. 192.168.47.1 It is under the NAT settings
        Record the DHCP range used by the NAT i. 192.168.47.128-254 ii. It is under the DHCP settings d. Record the other nodes that are static on the NAT network i. My host system has a static IP on this network. ii. This can be seen by looking vmnetX (e.g. vmnet8) iii. My host is: 192.168.47.2
    Make sure that all VMs have at least two interfaces a. First interface is a host-only network b. Second interface is the NAT network
    Install the admin node VM.
    Log in and get to root access
    Run: cd /opt/dell/barclamps/network/chef/data_bags/crowbar
    Run: cp bc-template-network.json /root/network.json.backup
    Edit bc-template-network.json a. Change the network node from single to dual – about line 7 b. Edit the public network stanza – line 146 i. Turn off vlans: use_vlan => false – line 149 ii. Change subnet to the values from 1.a. -> 192.168.47.0 iii. Change mask to the values from 1.a -> 255.255.255.0 iv. Change broadcast to figured out value from the two above -> 192.168.47.255 v. Change Router to the value from 1.b -> 192.168.47.1 vi. Change the range for hosts to not overlap with the NAT DHCP range, but leave a hole for floating
    Current default range is 2-49.
    Change it to not include the statics. A reasonable setup would be 3-25
    E.g. start => 192.168.47.3 end => 192.168.47.25 vii. Change the range for dhcp to not overlap with the NAT DHCP range, but leave a hole for floating
    Current default range is 50-127
    Change it not include the statics. A reasonable setup would be 26-49 c. Edit the nova_floating network – line 176 i. Turn off vlans: use_vlan => false ii. nova_floating is a subnet mask based subset of the public network. iii. The default uses the 3rd quarter but that overlaps with the NAT default. iv. Change the network to the 2nd quarter if you followed the suggestions above. v. Subnet needs to be the 64. E.g 192.168.47.64 vi. Netmask needs to be: 255.255.255.192 vii. Broadcast needs to be the 127 address: 192.168.47.127 viii. Host range need to be 65-126. E.g. start => 192.168.47.65 end end => 192.168.47.126
    Run: cd /tftpboot/ubuntu_dvd/extra
    Run: ./install (fqdn of admin node)
    Run: crowbar network allocate_ip default (fqdn of admin node) public host 192.168.47.10 a. Address allows you to force the ip for the admin node. b. I used the 10 address to match the admin 10 address
    Run: chef-client
    Deploy applications like normal.

Last edited by juddmaltin-dell, 3 minutes ago 