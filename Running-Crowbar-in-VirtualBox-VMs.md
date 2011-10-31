This page details how Crowbar can be installed and run within VirtualBox.

## The Main Prerequisites
* The Openstack Crowbar ISO - http://crowbar.zehicle.com/openstack111014.iso
* VirtualBox for OS X - http://download.virtualbox.org/virtualbox/4.1.4/VirtualBox-4.1.4-74291-OSX.dmg

### Install Virtualbox on a remote Ubuntu maschine ###

You need to have root access to the maschine you want to install Virtualbox. There are several steps needed to install Virtualbox. You can get more information about the installation at the following location:

* [http://wiki.ubuntuusers.de/virtualbox/Installation](http://wiki.ubuntuusers.de/virtualbox/Installation)

Virtualbox can be downloaded from: [https://www.virtualbox.org/wiki/Linux_Downloads](https://www.virtualbox.org/wiki/Linux_Downloads)

First we must add the repository key and the apt repository itself to the apt environment:
 
    wget -q http://download.virtualbox.org/virtualbox/debian/oracle_vbox.asc -O- | sudo apt-key add - 
    deb http://download.virtualbox.org/virtualbox/debian maverick contrib non-free 

The second step ist to update the apt cache and install Virtualbox:

    apt-get update 
    apt-get install virtualbox-4.1       
    
For remote access to the console we need the Virtualbox extension pack. 

    wget http://download.virtualbox.org/virtualbox/4.1.4/Oracle_VM_VirtualBox_Extension_Pack-4.1.4-74291.vbox-extpack
    VBoxManage extpack install Oracle_VM_VirtualBox_Extension_Pack-4.1.4-74291.vbox-extpack    
    
Now we are able to move on and configure the Virtualbox environment

## Configure Three Host-Only Networks in VirtualBox

### Virtualbox GUI  ###

* To configure first virtual host-only `192.168.124.1/24` network (used for communication between Crowbar and Crowbar-provisioned nodes):
    * In **VirtualBox** -> **Preferences** -> **Networking** add a new Host-only network:
        * IPv4 Address: `192.168.124.1`
        * IPv4 Network Mask: `255.255.255.0`
        * IPv6 Address:
        * IPv6 Network Mask Length: `0`

* To configure second virtual host-only `192.168.122.1/24` network (used for communication between nodes provisioned for use with Openstack):
    * In **VirtualBox** -> **Preferences** -> **Networking** add a new Host-only network:
        * IPv4 Address: `192.168.122.1`
        * IPv4 Network Mask: `255.255.255.0`
        * IPv6 Address:
        * IPv6 Network Mask Length: `0`

* To configure third virtual host-only `192.168.126.1/24` network (used for communication to Openstack instances).
    * In **VirtualBox** -> **Preferences** -> **Networking** add a new Host-only network:
        * IPv4 Address: `192.168.126.1`
        * IPv4 Network Mask: `255.255.255.0`
        * IPv6 Address:
        * IPv6 Network Mask Length: `0`

### Virtualbox commandline 

Virtualbox provides an extensive commandline interface. We can use that to configure every aspect of the installation. To configure the three host-only networks enter the following:

    /usr/lib/virtualbox/VBoxNetAdpCtl vboxnet0 add
    /usr/lib/virtualbox/VBoxNetAdpCtl vboxnet0 192.168.124.1 netmask 255.255.255.0
    /usr/lib/virtualbox/VBoxNetAdpCtl vboxnet1 add
    /usr/lib/virtualbox/VBoxNetAdpCtl vboxnet1 192.168.122.1 netmask 255.255.255.0
    /usr/lib/virtualbox/VBoxNetAdpCtl vboxnet2 add
    /usr/lib/virtualbox/VBoxNetAdpCtl vboxnet2 192.168.126.1 netmask 255.255.255.0
                                    
## Create a new VM for the Crowbar Server

### With Virtualbox GUI ###

* **Settings**
    * **General** -> **Basic**
        * Name: `Crowbar Server`
        * Operating System: `Linux`
        * Version: `Ubuntu (64 bit)`
    * **System** -> **Motherboard**
        * Base Memory: `1024` MB
        * Boot Order:
            * [X] Floppy
            * [X] CD/DVD-ROM
            * [X] Hard Disk
            * [ ] Network
        * Chipset: `PIIX3`
        * Extended Features:
            * [X] Enable IO APIC
            * [ ] Enable EFI (special OSes only)
            * [X] Hardware clock in UTC time
            * [X] Enable absolute pointing device
    * **Network** -> **Adapter 1**
        * Attached to: `Host-only Adapter` (this will be eth0)
        * Name: Choose the 192.168.124.1 host-only network name
        * Adapter Type: `PCnet-FAST III (Am79C973)`
        * Promiscuous Mode: `Deny`
        * [X] Cable connected
    * **Network** -> **Adapter 2**
        * Attached to: `NAT` (this will be eth1)
        * Adapter Type: `PCnet-FAST III (Am79C973)`
        * [X] Cable connected

### With Virtualbox Command-Line ###

This is a starting point to automate this process or to be able to create the node on a headless environment. Use the create_crowbar.rb script to create the above server.

The script uses the [virtualbox gem](https://github.com/mitchellh/virtualbox) so you first have to install ruby, rubygems and the virtualbox gem.

A nice and always up to date install description can be found in the [chef knife bootstrap scripts](https://github.com/opscode/chef/blob/master/chef/lib/chef/knife/bootstrap/ubuntu10.04-gems.erb).

    apt-get install -y ruby ruby1.8-dev build-essential wget libruby-extras libruby1.8-extras
    wget http://production.cf.rubygems.org/rubygems/rubygems-1.6.2.tgz
    tar zxf rubygems-1.6.2.tgz
    cd rubygems-1.6.2/
    ruby setup.rb --no-format-executable
    gem install virtualbox  
    
With the virtualbox gem in place the crowbar admin instance can be created with the create_crowbar.rb script:

    git clone git://github.com/iteh/crowbar-virtualbox.git
    cd crowbar-virtualbox
    # fix the path on line 176 to point to your openstack-crowbar iso (starting with VBoxManage storage attach)
    ruby create_crowbar.rb

This will create an instance and output how to start it in headless mode. If you installed the Virtualbox extension pack you can access the instance on the default rdp port 3389. To access this from a remote host you can use a ssh tunnel connection:

    ssh -L 3389:localhost:3389 root@<remote host>

To be able to access the maschine from a remote location you need a rdp client. For OS X you can use the [client provided by Microsoft](http://www.microsoft.com/mac/remote-desktop-client). 

## Create a new VM for use as a Client Node
This node is used to test provisioning from the Crowbar Server.

* **Settings**
    * **General** -> **Basic**
        * Name: `Crowbar Client`
        * Operating System: `Linux`
        * Version: `Ubuntu (64 bit)`
    * **System** -> **Motherboard**
        * Base Memory: `1024` MB
        * Boot Order:
            * [X] Network
            * [X] Hard Disk
            * [ ] Floppy
            * [ ] CD/DVD-ROM
        * Chipset: `PIIX3`
        * Extended Features:
            * [X] Enable IO APIC
            * [ ] Enable EFI (special OSes only)
            * [X] Hardware clock in UTC time
            * [X] Enable absolute pointing device
    * **Network** -> **Adapter 1**
        * Attached to: `Host-only Adapter` (this will be eth0)
        * Name: Choose the 192.168.124.1 host-only network name
        * Adapter Type: `PCnet-FAST III (Am79C973)`
        * Promiscuous Mode: `Deny`
        * [X] Cable connected
    * **Network** -> **Adapter 2**
        * Attached to: `Host-only Adapter` (this will be eth1)
        * Name: Choose the 192.168.122.1 host-only network name
        * Adapter Type: `Intel PRO/1000 MT Server (82545EM)`
        * Promiscuous Mode: `Deny`
        * [X] Cable connected
    * **Network** -> **Adapter 3**
        * Attached to: `Host-only Adapter` (this will be eth2)
        * Name: Choose the 192.168.126.1 host-only network name
        * Adapter Type: `Intel PRO/1000 MT Server (82545EM)`
        * Promiscuous Mode: `Deny`
        * [X] Cable connected

## Install Crowbar
Steps taken from https://github.com/dellcloudedge/crowbar/wiki/Install-crowbar

1. Boot using the ISO or physical DVD and it will set up Ubuntu 10.10 and stage Crowbar for install
1. Log in as `crowbar`/`crowbar` (Note: for v1 and pre 9/1/11 ISOs, the username/password is `openstack`/`openstack`)
1. Switch to root access

    ```
    sudo -i
    ```

1. Change to the scripts directory (the installer script is located in this directory):

    ```bash
    cd /tftpboot/ubuntu_dvd/extra
    ```

1. Run the installer script:

    ```bash
    # The FQDN can be set to whatever you want your admin node to have, but this default is fine.
    ./install admin.crowbar.org
    ```

Once the install script completes, a web interface should be available and accessible from the host at http://192.168.124.10:3000.

### Fix Included UEC Image
The included UEC pre-built image that comes with the Crowbar ISO is not complete or usable.  A proper UEC image must be copied into the Crowbar Admin node before setting up the 'nova' barclamp.

1. SSH into the Crowbar Admin node

    ```bash
    ssh crowbar@192.168.124.10
    ```

1. Bring up the NAT interface (eth1) to enable communication with the external host LAN

    ```bash
    sudo dhclient eth1
    ```

1. Download the appropriate UEC image:

    ```bash
    sudo curl -o /tftpboot/ubuntu_dvd/extra/files/ami/ubuntu-11.04-server-uec-amd64.tar.gz http://uec-images.ubuntu.com/releases/11.04/release/ubuntu-11.04-server-uec-amd64.tar.gz
    ```

## Getting OpenStack Installed
Following the process outlined at http://www.youtube.com/watch?v=5r0Dh-r3XZg

1. Turn on the one or more VMs that will act as hosts which Crowbar can provision (as described above).
    * Wait for the VM to show up in the Crowbar Admin web UI with a **blinking yellow** icon indicating Sledgehammer is waiting for instructions (the VM is ready to be allocated)
    * The VM will display something like the following on the console when it has reached a state ready for allocation:

        ```bash
        BMC_ROUTER=
        BMC_ADDRESS=192.168.124.163
        BMC_NETMASK=255.255.255.0
        HOSTNAME=d08-00-27-cf-03-f6.crowbar.org
        NODE_STATE=false
        ```
1. SSH into the Crowbar server (the password is `crowbar`):

    ```bash
    ssh crowbar@192.168.124.10
    ```

1. When nodes are discovered, they must be allocated.  The following process can be used to allocate nodes:
    1. Get a list of discovered nodes:

        ```bash
        sudo /opt/dell/barclamps/crowbar/bin/crowbar_machines -U crowbar -P crowbar list
        ```
    1. Allocate the node(s):

        ```bash
        sudo /opt/dell/barclamps/crowbar/bin/crowbar_machines -U crowbar -P crowbar allocate <<node_name>>
        ```

    1. The client node will begin the allocation which includes:
        * Initial Chef run
        * Reboot
        * Install of base system via PXE & preseed
        * Reboot into newly installed system (login prompt)

### OpenStack Installation Order
Order matters when provisioning OpenStack pieces on the various host nodes.  The proper order is as follows:

#### Glance
Create a new Proposal for Glance:

1. Within the Glance Proposal setup under the **Deployment** section, drag the VM hostname from **Available Nodes** into the **glance-server** box.
1. Click **Apply Proposal** to initiate setting up the Glance service on the selected host.

#### Nova
Create a new Proposal for Nova:

1. Within the Nova Proposal setup under the **Attributes** section:
    * When using VirtualBox to run the OpenStack environment, set the `libvirt_type` to `qemu`.
1. Drag the hostname from **Available Nodes** to **nova-multi-controller** for the host which will operate as the controller node for the OpenStack cloud.
1. Drag the hostname from **Available Nodes** to **nova-multi-compute** for the host(s) which will operate as the compute nodes (where instances are actually run).
    * In a single node OpenStack setup, the same host will be in both the **nova-multi-controller** & **nova-multi-compute** boxes.
1. Click **Apply Proposal** to initiate setting up the Nova service on the selected host(s).

#### Nova Dashboard
Create a new Proposal for Nova Dashboard:

1. Within the Nova Dashboard Proposal setup under the **Deployment** section, drag the hostname from **Available Nodes** to **nova_dashboard-server** for the host that will serve the Dashboard for the OpenStack cloud.
1. Click **Apply Proposal** to initiate setting up the Nova Dashboard service on the selected host.

#### Keystone
Create a new Proposal for Keystone:

1. Within the Keystone Proposal setup under the **Deployment** section, drag the hostname from **Available Nodes** to **keystone-server** for the host that will service Keystone for the OpenStack cloud.
1. Click **Apply Proposal** to initiate setting up the Glance service on the selected host.

#### OpenStack Dashboard Login
To access the Openstack Dashboard, go to the **System Nodes** page and click the node on which you installed the nova-dashboard.  From here, you'll see a series of **Links** available on this particular node.  Click on the one that reads, **Nova Dashboard**.  The default login for the OpenStack Dashboard is:

* Username: **`admin`**
* Password: **`secrete`**

### Getting Project Zipfile
By default a **nova** user is created.  To get the credentials zipfile, perform the following process:

1. SSH into the nova controller node created by Crowbar:

   ```bash
   ssh crowbar@192.168.124.xxx
   ```

1. Issue the following command to get the credentials for the 'nova' user:

   ```bash
   sudo nova-manage project zipfile --project demo --user nova
   ```

1. A file named **`nova.zip`** will be deposited in the **crowbar** user home directory
1. Exit out of the nova controller node & scp the file to your desktop

   ```bash
   scp crowbar@192.168.124.xxx:~/nova.zip ~/
   ```

## Troubleshooting
* If the Crowbar web interface suddenly throws an error, restart Apache by running the following command, then try to reload the page:

   ```bash
   /etc/init.d/apache2 restart
   ```

## Dev Mode
Putting the Crowbar service in **Dev Mode** activates the full functionality of the **Bulk Edit** feature which is still experimental.

* To enable Dev mode:

    ```bash
    /opt/dell/bin/dev_mode.sh
    ```

* To disable Dev mode:

    1. Kill the running Dev mode process by holding `Ctrl-C`
    1. Restart Apache:

        ```bash
        service apache2 restart
        ```

    1. Start Crowbar service (it will likely take a minute)

        ```bash
        service crowbar start
        ```

## Resources
 * https://www.virtualbox.org/manual/ch01.html#intro-installing VirtualBox Extensions - Adds PXE for Intel cards, USB 2.0 & some other enhancements