This is a list of some of the Defects that we are currently tracking. If you have any questions please ask on the Crowbar IRC channel. Updated 5/29/2013

----

| Formatted ID | Creation Date | Name | State |
| DE1100 | Jan 15, 2013 | duplicate nodes in Chef (only) after a delete | Deferred |
| DE1155 | Apr 10, 2013 | crowbar automatically chooses a node for cinder without checking that a node has more than 1 disk | Deferred |
| DE1161 | Apr 30, 2013 | All files that are managed by crowbar need to be marked | Deferred |
| DE1225 | May 17, 2013 | opening create proposal automatically creates one | Deferred |
| DE1229 | May 17, 2013 | closing UI proposal automatically jumps to all barclamps view | Deferred |
| DE476 | Nov 9, 2011 | network barclamp dosesn't clean up vlan interface on node when switching from signle to dual | Doc |
| DE806 | May 8, 2012 | Alias name match prevention is fooled by capitalization - can cause BIND failure | Doc |
| DE978 | Sep 6, 2012 | nagios pid file fail to read | Doc |
| DE986 | Sep 11, 2012 | Problem using unallocated system as Nova Volume | Doc |
| DE1027 | Oct 15, 2012 | Creating Swift proposal before Keystone causes Swift install to hang | Doc |
| DE67 | Jun 20, 2011 | INSTALL: connecting with HTTPS produces bad SSL message error | Open |
| DE1015 | Oct 3, 2012 | Success status lines on gui in different color than error messages | Open |
| DE1022 | Oct 10, 2012 | MTU enabled with Bonded 10G fails to install | Open |
| DE1040 | Nov 9, 2012 | if there are powered off nodes, with BMC's addresses in the crowbar range, duplicate IP's are assgined | Open |
| DE1057 | Dec 4, 2012 | Openstack Dashboard login fails for certain deployments | Open |
| DE1070 | Dec 10, 2012 | eqlx driver error path produces double exception | Open |
| DE1142 | Mar 20, 2013 | Nova Dashboard URL using internal only | Open |
| DE1143 | Mar 21, 2013 | Hadoop installs the PostGRE DB to the Edge Node | Open |
| DE1149 | Apr 3, 2013 | user guide link 404's on github | Open |
| DE1159 | Apr 29, 2013 | Chef UI login page | Open |
| DE1166 | May 1, 2013 | Need to remove SQLlite option from Quantum barclamp | Open |
| DE1167 | May 1, 2013 | UI group status not updated correctly | Open |
| DE1174 | May 6, 2013 | Hadoop 2.3 : Need to discuss/support the notion of rack_id in Crowbar. | Open |
| DE1180 | May 7, 2013 | cinder UI | Open |
| DE1181 | May 7, 2013 | NoVNC console does not work | Open |
| DE1182 | May 7, 2013 | Rabbit MQ does not default a PWD. | Open |
| DE1183 | May 7, 2013 | Glance- Backing type swift (UI) | Open |
| DE1184 | May 7, 2013 | Quantum DB back-end (UI) | Open |
| DE1190 | May 7, 2013 | Nagios Nova issues | Open |
| DE1191 | May 7, 2013 | Warnings in Nagios | Open |
| DE1192 | May 7, 2013 | Online Help link in Crowbar goes to an outdated URL | Open |
| DE1193 | May 7, 2013 | UI and Crowbar does not enforce single proposal | Open |
| DE1196 | May 8, 2013 | Quantum flat network issues | Open |
| DE1199 | May 9, 2013 | chef-server process is listening all interfaces | Open |
| DE1200 | May 9, 2013 | Config files with passwords are world readable | Open |
| DE1201 | May 9, 2013 | Logging Levels are set to maximum in the Quantum.conf file | Open |
| DE1208 | May 14, 2013 | Unable to login to Horizon if Cinder installed on non-controller machine | Open |
| DE1212 | May 14, 2013 | rabbitmq showed queed and now it does not | Open |
| DE1217 | May 16, 2013 | Tempest does not select a default node | Open |
| DE1218 | May 16, 2013 | Swift txt in barclamp page | Open |
| DE1221 | May 17, 2013 | Forget did not Forget in chef client/node | Open |
| DE1222 | May 17, 2013 | Allocated installing node transitioned to Discovered | Open |
| DE1224 | May 17, 2013 | Quantum UI | Open |
| DE1226 | May 17, 2013 | UI for all barclamps | Open |
| DE1227 | May 17, 2013 | move pull from source to the bottom of each proposal instead of the top | Open |
| DE1228 | May 17, 2013 | swift UI | Open |
| DE1233 | May 23, 2013 | Quantum Barclamp in GRE deployed without a network defined | Open |
| DE1234 | May 24, 2013 | creating a proposal called nodes gives an error 500 and you cannot delete it | Open |
| DE1235 | May 24, 2013 | not enforiceing required roles | Open |
| DE950 | Aug 1, 2012 | dev setup fails after github password change | Fixed |
| DE1118 | Feb 13, 2013 | nodes with multiple NIC's pause during RHEL install | Fixed |
| DE1156 | Apr 10, 2013 | modidy text for cinder barclamp | Fixed |
| DE1168 | May 2, 2013 | Creating a security group via quantum CLI fails | Fixed |
| DE1171 | May 3, 2013 | BMC address is not updated after BMC Update | Fixed |
| DE1176 | May 6, 2013 | Can't create a new group in Crowbar | Fixed |
| DE1179 | May 7, 2013 | Cinder UI | Fixed |
| DE1185 | May 7, 2013 | Network options are also in the Nova barclamp as well as Quantum | Fixed |
| DE1187 | May 7, 2013 | SSH does not work | Fixed |
| DE1195 | May 8, 2013 | Cinder Proposal fails to apply with "type" set to "local" | Fixed |
| DE1203 | May 10, 2013 | Swift fails to deploy | Fixed |
| DE1207 | May 14, 2013 | VMs do not get Fixed address assigned at spawn time | Fixed |
| DE1220 | May 17, 2013 | Only raw view is available in quantum create/edit proposal | Fixed |
| DE905 | Jun 26, 2012 | Need to add validity checks to Nova Volume param fields | Release Note |
| DE915 | Jun 28, 2012 | Redhat Network Warning during Install - CAP_SYS_MODULE | Release Note |
| DE1122 | Feb 22, 2013 | Node names are treated as case sensative and should not be. | Release Note |
| DE1133 | Mar 11, 2013 | Hadoop 2.1.1 Failed/Non-optimal drives being used in the creation of RAID arrays | Release Note |
| DE1238 | May 28, 2013 | Node edit - two UI button labels changed | Submitted |
| DE1239 | May 28, 2013 | Chef run fails on Controller node | Submitted |