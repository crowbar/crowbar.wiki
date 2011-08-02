It is helpful to be able run Crowbar on a virtual hardware for testing, development, and training.  We highly recommend this approach and have used it extensively.  We deployed Crowbar systems using KVM, Xen and VMware.  While this is a good way to test Crowbar & Chef deployment; it may not be a great way to actually test Nova functionality unless you've considered running VMs in VMs and snakes eating their own tails.  Discretion is advised. 

For reference, we'll target VMware Workstation.  Other platforms will work equally well.

 1. Get the ISO as per the Crowbar build instructions

1. Open up VMware Workstation ( ->n equals click Next) 
   1. Configure Network
       1. Click Edit Virtual Network (you will need local admin rights on your PC if you don't have them already)
       1. Click on VMnet 8 set the options to:
          1. Enable Host-only (connect VMs internally in a private network)
          1. Enable connect a host virtual adapter to this network
          1. Disable use local DHCP service to distribute IP addresses to VMs  **[THIS IS VERY IMPORTANT]**
          1. subnet IP 192.168.124.0/255.255.255.0 
       1. Load the Openstack Installer Machine
          1. Uncompress the installer to the directory that you want the Virtual Machine to run in.
          2. Open VMWare Workstation
               3. File -> Open ->point to the Openstack Intaller .vmx
               4. Configure the network adaptor to use VMnet 8.
               5. Configure the CD/DVD to use the "Current openstack iso"
               6. Boot the VMware.
               7. Say "Copied it" when asked
               8. Once booted login with openstack/openstack
               9. Confirm eth0 is up and running
                     1. If Not
                           1. do a dmesg | grep eth
                           2. Find out what eth number the OS assigned the adaptor
                           3. Change /etc/network/interfaces to use that eth number instead of the eth0
                           4. Change /etc/default/dhcp3-server to use eth number
                           5. reboot 
         3. Configure New Machine
               1. File -> New
               2. Virtual Machine
               3. Custom ->n
               4. Virtual Machine Hardware Compatibility: Best Available (I use Workstation 6.5-7.x) ->n
               5. Install from: Select -> I will installthe operating system later. ->n
               6. Guest Operting System: Select Linux Version: Ubuntu ->n
               7. Virtual machine name: "you select" Locaction: "you select" ->n
               8. Processors: 1 with 2 cores ->n
               9. Memory: Should be 2 gb (minimum is 1 Gb or bad things happen!)
              10. Network Connection: Use Default ->n
              11. For the hard drives I create new virtual disk using LSI Logic - SCSI at 20GB
              12. On the Finish Page select Finish
              13. Now right click on Ubuntu and select "Settings"
              14. Click on Network Adapter
                     1. Make Sure Device Status is Connect at power on
                     2. Select Custom: Specific virtual network: VMnet8 (Host-only) 
              15. Click on Add - Add one more Network Adapters with the same config (though more is fine).
              16. Click on Add - Add a second 20GB Hard Disk
              17. Click "Ok" and you are ready to power on
              18. Power on the Virtual Machine and let it install 
         4. While it is installing create two more machines with the following changes:(these are the Host Nodes)
               1. Two network adapters
               2. Minimum RAM is 512 Mb.  Recommended is >1 Gb
               3. Add a second 20GB Hard Disk
               4. CD/DVD is not set to boot iso 

Back to Crowbar

Updating Crowbar

There is no need to recreate virtual machines to update:

   1. Grab the latest ISO
   2. Set it as the CD in the OpenStack Installer VM, and power up that VM
   3. Power up the admin node, using F12 to select a network boot, and it should install the latest version 