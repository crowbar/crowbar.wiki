It is helpful to be able run Crowbar on a virtual hardware for testing, development, and training.  We highly recommend this approach and have used it extensively.  We deployed Crowbar systems using KVM, Xen and VMware.  While this is a good way to test Crowbar & Chef deployment; it may not be a great way to actually test Nova functionality unless you've considered running VMs in VMs and snakes eating their own tails.  Discretion is advised. 

### Note on Linux and VMWare!
Do not use VMware if you use Linux + Networkmanager
Be very careful cause VMware really deletes your eth0 and does not
set it up proper after uninstalling VMware!
You do not have this issue using VMware + Windows.
So the solution is Windows + VMware or Linux + VBox.
If it is to late and you already loose your eth0 google for "vmware linux eth0 missing {Your Linux Version}"


## Steps
For reference, we'll target VMware Workstation.  Other platforms will work equally well.

1. Get the ISO as per the [[Build Crowbar.ISO]] instructions

1. Open up VMware Workstation [VMplayer will not work due to networking config] ( ->n equals click Next) 
   1. Configure Network
       1. Click Edit Virtual Network (you will need local admin rights on your PC if you don't have them already)
       1. Click on VMnet 8 set the options to:
          1. Enable Host-only (connect VMs internally in a private network)
          1. Enable connect a host virtual adapter to this network
          1. Disable use local DHCP service to distribute IP addresses to VMs  **[THIS IS VERY IMPORTANT]**
          1. subnet IP 192.168.124.0/255.255.255.0 
         1. Configure New Machine
             1. File -> New
             1. Virtual Machine
             1. Custom ->n
             1. Virtual Machine Hardware Compatibility: Best Available (I use Workstation 6.5-7.x) ->n
             1. Install from: Select -> I will install the operating system later. ->n
             1. Guest Operating System: Select Linux Version: Ubuntu ->n
             1. Virtual machine name: "you select" Location: "you select" ->n
             1. Processors: 1 with 2 cores ->n
             1. Memory: Should be 2 gb (minimum is 1 Gb or bad things happen!) more is better if you have it.
             1. Network Connection: Use Default ->n 
             1. For the hard drives I create new virtual disk using LSI Logic - SCSI at 20GB
             1. On the Finish Page select Finish
             1. Now right click on Ubuntu and select "Settings"
             1. Click on Network Adapter
                1. Make Sure Device Status is Connect at power on
                1. Select Custom: Specific virtual network: VMnet8 (Host-only) 
             1. Click on Add - Add one more Network Adapters with the same config (though more is fine).
             1. Click on Add - Add a second 20GB Hard Disk (optional)
             1. Click "Ok" and you are ready to power on
             1. Power on the Virtual Machine and let it install 
         1. While it is installing create two+ more machines with the following changes:(these are the Host Nodes)
             1. Two network adapters
             1. Minimum RAM is 512 Mb.  Recommended is >1 Gb
             1. Add a second 20GB Hard Disk
             1. CD/DVD is not set to boot iso 

1. Once the VMs are configured, you need to set the NIC hardware emulation to e1000.
   1. Open the *.vmx file for each VM in an editor
   1. Search for ethernet0.virtualDev
   1. If this entry exists, then be sure it is set to "e1000"
   1. If this entry does not exist, then add the following line in the ethernet0 section:
      * ethernet0.virtualDev = "e1000"
   1. Repeat the above for each of the NICs on the VM.  For example, search for ethernet1.virtualDev for the second NIC.


Now you need to [[Install Crowbar]].  Remember, the nodes must PXE (network) boot! 

As all further steps (configuring networks, rolling out OpenStack etc.) are similar to those from [ Running Crowbar in VirtualBox VMs ] ( https://github.com/crowbar/crowbar/wiki/Running-Crowbar-in-VirtualBox-VMs ) please continue reading that page.

There is a video of this process: http://youtu.be/YSsCb5sJT5k