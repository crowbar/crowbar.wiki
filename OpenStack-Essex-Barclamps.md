_**UNDER DEVELOPMENT!**_

This page will contain information about the OpenStack Essex Barclamps

## The OpenStack suite includes:
* OpenStack meta-barclamp
* Nova
* Horizon
* Glance (requires SQL & Keystone)
* Keystone (requires SQL)
* Swift
* Quantum (incubated)

## Known Issues:
* No images in Horizon for deployment
   * issue: glance recipe doesn't upload the image.  
   * solution:
      * log into the glace server 
      * sudo -i
      * delete all the files in /var/lib/glance/raw_images
      * rerun chef-client


