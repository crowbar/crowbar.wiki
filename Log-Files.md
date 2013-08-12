Many useful logs are captured on the admin node, in following locations: 

| *Location* | *what's in it* | *when to collect* |
| ---------- | -------------- | ----------------- |
| /var/log/install.log | Admin node install log | if anything went wrong during the admin node install itself. |
| /var/log/install-&lt;component&gt;.log | Admin node install log | Stdout for commands pertaining to a specific component of the install process. Components are gem, apt, chef, knife, keys, svc, validation. Svc are actions that modify services. Validation is the JSON validators. |
| /var/log/install-&lt;component&gt;.err | Admin node install log | Stderr for commands pertaining to a specific component of the install process. Components are gem, apt, chef, knife, keys, svc, validation. Svc are actions that modify services. Validation is the JSON validators. |
| /install-logs/* | HW update install log | log files named with MAC address prefix. If a single machine failed, grab the relevant file. If many - grab them all |
| /install-logs/*-hw-problem.log | HW problem reports | This is a subset of the hardware update log, which captures errors that lead to the node being declared as having a "problem" during hw update/install. |
| /opt/dell/crowbar_framework/log/production.log | Crowbar server log | Useful for anything crowbar related - mostly empty now, data in syslog |
| /opt/dell/crowbar_framework/log/d*.chef_client.log | Chef client logs from allocated nodes | Useful for debugging Chef recipe issues on allocated nodes. Note that these are the same as /var/log/chef/client.log on the allocated nodes. |
| /var/log/syslog | System logger - contains aggregated logs from the admin node and the compute nodes - controlled by the logging barclamp ||
| /var/log/chef/server.log | the Chef server's log file | useful in general. |
| /var/log/apache2/error.log | output from things that run in the apache context | in general. when chef-client is kicked by crowbar on host nodes, their output is here. |
| /var/log/openstack_manager/log/%nodename%.log | | |
| /var/log/nodes/%node%.log | | |

On the target machine: 

| *Location* | *what's in it* | *when to collect* |
| ---------- | -------------- | ----------------- |
| /var/log/chef/client.log  | Crowbar client log | useful for anything crowbar related |
| /var/log/crowbar-join.log | non-admin node install/reboot log | if anything went wrong during the non-admin node install/reboot itself. |
| /var/log/crowbar-join-&lt;component&gt;.log | Non-admin node install/reboot log | Stdout for commands pertaining to a specific component of the crowbar-join/reboot process. Components are apt, chef, if-up, and time. |
| /var/log/crowbar-join-&lt;component&gt;.err | Non-admin node install/reboot log | Stderr for commands pertaining to a specific component of the crowbar-join/reboot process. Components are apt, chef, if-up, and time. |