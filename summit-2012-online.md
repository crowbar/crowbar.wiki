
<b>Video: </b><a href="http://youtu.be/U05apbOqq0k"><b>http://youtu.be/U05apbOqq0k</b></a>

## Online Mode (20 min)
Reduce size of packaging, Allow for more up to date releases, track closer to development

### Problem&nbsp;
Lack of internet access from parts of the system are limiting the options to upgrade, update, and deploy new pieces to an existing crowbar. This feature is to enable out-bound internet access to the crowbar deployment. This will be used by many other features. The goal of this feature is to enable external access to various components of the system.&nbsp;

### Justification&nbsp;
By enabling outbound internet access, we can enable other functions that can address upgrade and download of packages/pieces for faster deployment and upgrade. This also enables internal services to use external versions as needed (e.g. DNS, NTP, ...).&nbsp;

### Notes
* Design approach is to put a proxy on the Crowbar server as an intermediate to cache repositories
* This allows you to connect or not connect to the Internet.&nbsp; The proxy pulls the images to the admin node
* It will be possible for the installer to pre-populate the cache so that you can start with populated cache
* Polipo is the cache engine that we are considering now
&nbsp;&nbsp; * it is very small &amp; lightweight
&nbsp;&nbsp; * it has an offline mode which can be used for production.&nbsp; You can stage (cascade?) the proxy so that production does not pull directly from Internet
* SUSE already uses SMT (Subscription Management Tool) as a repository proxy/cache
&nbsp;&nbsp; * May need to think about chaining these proxies - we should talk
* SUSE currently dynamically configures DNS forwarding at install time based on the admin node's /etc/resolv.conf
