This page details how Crowbar can be installed and run within VirtualBox. 

_Note, currently this setup has been successfully ran where there is one VM for crowbar and a second VM for the deployment of all OpenStack services. Work related to a multi-node install is ongoing._

## The Main Prerequisites
* The Openstack Crowbar ISO - http://crowbar.zehicle.com/openstack111014.iso (Store this in your home directory!!!  If you change the storage location, you'll need to modify the below VBoxManage script accordingly to point to this file where it resides.)
* VirtualBox for OS X - http://download.virtualbox.org/virtualbox/4.1.4/VirtualBox-4.1.4-74291-OSX.dmg

## Configure Three Host-Only Networks in VirtualBox

### VirtualBox GUI  ###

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

### VirtualBox commandline 

VirtualBox provides an extensive command-line interface. The command-line interface can be used to configure every aspect of the installation. To configure the required three Host-only networks enter the following:

    /Applications/VirtualBox.app/Contents/MacOS/VBoxNetAdpCtl vboxnet99 add
    /Applications/VirtualBox.app/Contents/MacOS/VBoxNetAdpCtl vboxnet99 192.168.124.1 netmask 255.255.255.0
    /Applications/VirtualBox.app/Contents/MacOS/VBoxNetAdpCtl vboxnet98 add
    /Applications/VirtualBox.app/Contents/MacOS/VBoxNetAdpCtl vboxnet98 192.168.122.1 netmask 255.255.255.0
    /Applications/VirtualBox.app/Contents/MacOS/VBoxNetAdpCtl vboxnet97 add
    /Applications/VirtualBox.app/Contents/MacOS/VBoxNetAdpCtl vboxnet97 192.168.126.1 netmask 255.255.255.0
                                    
## Create a new VM for the crowbar_admin Server

### With VirtualBox GUI...###

* **Settings**
    * **General** -> **Basic**
        * Name: `crowbar_admin`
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

### ... or With the VirtualBox Command-Line Tools ###
Just copy and paste the following in its entirety.  These commands can be run directly at the Bash prompt, or they can all be placed as-is into a shell script and made executable with `chmod +x`.
```
#!/bin/bash
# Create and Register the crowbar_admin VM with VirtualBox
VBoxManage createvm --register --name 'crowbar_admin'

# Configure the crowbar_admin VM Storage Controllers
VBoxManage storagectl 'crowbar_admin' --name "IDE Controller" --add ide --controller PIIX4 --hostiocache on
VBoxManage storagectl 'crowbar_admin' --name "SATA Controller" --add sata --controller IntelAHCI --sataportcount 1 --hostiocache off

# Create an empty Fixed-size 8GB Hard Drive VDI
VBoxManage createhd --filename ~/VirtualBox\ VMs/crowbar_admin/crowbar_admin.vdi --size 8192 --variant Fixed

# Configure the settings for the crowbar_admin VM
VBoxManage modifyvm 'crowbar_admin' --nic1 hostonly --hostonlyadapter1 vboxnet99 --nictype1 Am79C973 --cableconnected1 on --nic2 nat --nictype2 Am79C973 --cableconnected2 on --memory 1024 --ostype 'Ubuntu_64' --ioapic on --rtcuseutc on --cpus 1 --pae off --boot1 floppy --boot2 dvd --boot3 disk --chipset piix3

# Attach the bootable Openstack Crowbar ISO to the crowbar_admin VM
VBoxManage storageattach 'crowbar_admin' --storagectl "IDE Controller" --device 0 --port 0 --type dvddrive --medium ~/openstack111014.iso

# Attach the 8GB hard drive to the crowbar_admin VM
VBoxManage storageattach 'crowbar_admin' --storagectl "SATA Controller" --port 0 --device 0 --type hdd --medium ~/VirtualBox\ VMs/crowbar_admin/crowbar_admin.vdi
```

## Create a new VM for use as a Client Node
This node is used to test provisioning from the crowbar_admin Server.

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
    sudo curl -o /tftpboot/ubuntu_dvd/extra/files/ami/ubuntu-11.04-server-uec-amd64.tar.gz http://uec-images.ubuntu.com/releases/11.04/release/ubuntu-11.04-server-cloudimg-amd64.tar.gz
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
1. SSH into the crowbar_admin Server (the password is `crowbar`):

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