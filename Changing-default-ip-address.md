# Change Default Crowbar (v1.1) Admin IP 
These notes summarise what is shown [in this video](http://www.youtube.com/watch?v=G5YEuipVJz8). Internally it is chef that manages the IP address of crowbar.

***Important**: do not run crowbar's installer until network changes are made.*

0. [Install from crowbar iso](https://github.com/crowbar/crowbar/wiki/Install-crowbar)
0. Once installed and booted, login as crowbar:crowbar
0. `sudo -i`
0. `cd /opt/dell/barclamps/network/chef/data_bags/crowbar`
0. `vi bc-template-network.json`

0. Edit the parameters under `"admin" : {…}` (You can ignore VLAN settings currently).

0. Change the various settings (IP address, Subnet, etc). See the help document at https://github.com/crowbar/barclamp-network/blob/master/doc/barclamps/crowbar/network.md. For there are different DHCP ranges:

	* **`admin`: this is the IP range for crowbar administrative nodes.**
	* `dhcp`: this is the IP range for nodes receiving/changing roles via discovery and control process
	* `host`: this is the IP range for crowbar managed nodes (e.g. nova, swift nodes)
	* `switch`: this is the IP range reservation for switch IP allocations. This is currently not used in Crowbar but present for future work.