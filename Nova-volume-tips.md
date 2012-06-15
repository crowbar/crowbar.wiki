For Essex, the OpenStack dashboard requires a nova-volume service to function and display properly.  Crowbar’s Nova Barclamp has been updated to have a new role, nova-volume.  The role allows a single node and defaults to the nova-multi-controller.  A node with the nova-volume role only will receive a RAID10 configuration to enable redundancy for the volume store.  The goal of this feature in this release is to meet enough to allow progress forward.  It is not optimized for performance.  The volume is created when the nova proposal is applied.  Changing nova-volume parameters after initial application may not work correctly. There is not code to clean up or remove a volume.
The nova barclamp has the following options for controlling the nova-volume used for the deployment.  
Attribute	Default	Range	Description
Name of Volume	nova-volumes	String	The name of the volume-group created on the nova-volume node.
Type of Volume	raw	raw, local	This field indicates the type of volume to create. If raw is specified, the system attempts to use the remaining unused disks to create a volume group.  If the system doesn’t have additional free drives, the system will switch to local.  Local uses a local file in the existing filesystem based upon other parameters.
Volume File Name	/var/lib/nova/volume.raw	Path	When local type is chosen or fallen back to, this field is the name of the file in the file system to use.
Maximum File Size	2000000000000	Any integer	When local type is chosen or fallen back to, this field defines the maximum size of that file.  If the file is too big for the file system, the size of the file will be capped to 90% of the free space in that filesystem (at the time of creation).
Disk Selection Method	all	first, all, selected	When raw type is chosen, this field indicates how to select the disks to use for volume construction.  All means use all available.  First means use the first one detected.  Selected means use the ones selected in the list below this option.
Toggle boxes for each disk	None selected	Toggles	These toggles indicate the size and available disks on the node currently in the nova-volume role.  This list is dynamically updated as nodes are move to and from the nova-role in the deployment section.  Selected disks are used exclusively if the raw type is selected.

Once the nova_dashboard and nova proposals are applied, the OpenStack Dashboard can be used to create, attached, detach, and destroy volumes.  The “Instances & Volumes” tab of the navigation column allow for manipulation for volumes.  These options should function and work.   Volumes can be snapshotted and should be visible in the “Images & Snapshots” tab.    Attached volumes can be validated by logging into the vm and running “fdisk –l”.
There are some current issues with nova volume that will need to be published.  The main known issue is: https://bugs.launchpad.net/ubuntu/+source/libvirt/+bug/996840.  This bug has been hacked in the code base to work around it. 

| Left align | Right align | Center align |
|:-----------|------------:|:------------:|
| This       |        This |     This     |
| column     |      column |    column    |
| will       |        will |     will     |
| be         |          be |      be      |
| left       |       right |    center    |
| aligned    |     aligned |   aligned    |