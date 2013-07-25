See all, [[Barclamp List]]

## Overview

This barclamp deploys Openstack Swift.

Here are a few quick notes about what's required:

1. Swift storage nodes will use all available disks (other than the first one /dev/sda) on a node.  To install swift you need to have your storage nodes w/ at least 2 disks
1. Swift uses the ‘storage’ and ‘public’ networks. The proxy nodes communicate with the storage nodes over the  ‘storage’ network. By default it uses vlan 200. If this network is not functional, setup will fail
1. You need to have at least as many storage nodes as zones (the defaults are currently setup for easy testing w/ just 2 storage nodes)
1. The default disk <-> zone mapping is pretty rudimentary, and uses a simple round robin scheme… 
1. If you choose to use keystone authentication, you must first install keystone and its dependencies
1. Pre-Pebbles (Crowbar 1.6): Swift-proxy and swift-proxy-acct are almost the same, with the distinction that swift-proxy-acct has swauth account management enabled. You probably want the –acct if you’re deploying w/ swauth
1. In Pebbles, Crowbar 1.6, swift-proxy-acct is not available.  Keystone authentication is your only option.

Once you’ve ensured the above is ok, just create a proposal for swift, choose your nodes and have at it ;)

We encourage you to create several swift-storage nodes, as well as several swift-proxy nodes.  swift-dispersion and swift-ring-compute both need to be on hosts that are also of role swift-proxy.

## Testing your swift-proxy installation

You got Swift Object Storage all setup with multiple swift-proxy and swift-storage nodes.  You've got it authenticating against Keystone.  Isn't Crowbar helpful?  Now how can the skeptic test it?  Things have changed with Grizzy - these are the commands that work:

0) ssh into one of your swift-proxy boxen

    ssh crowbar@proxy1

1) check to see that you can authenticate at all with default parameters:

    $ swift -V 2 -A http://localhost:5000/v2.0 -U admin:admin -K crowbar --verbose stat

NOTA BENE:  The "Auth Token" value (it's long) will be required for the curl commands that follow.  I've only included the first few bytes of the Auth Token, but you must paste all of it.

BETTER PRACTICE: Set environment variables for less typing:

    export OS_PASSWORD=crowbar
    export OS_AUTH_URL=http://localhost:5000/v2.0
    export OS_USERNAME=admin
    export OS_TENANT_NAME=admin
    export OS_AUTH_TOKEN=<FROM ABOVE!>

EVEN BETTER PRACTICE:  I got sick of typing all that in, so I wrote a perl script to emit the proper "export" commands.

https://github.com/crowbar/crowbar-utils/blob/master/bash_utils/swift_env_setup.pl

2) Create a nice sized file with plenty of randomness and grab a checksum:

    crowbar@d08-00-27-cf-03-a3:~$ dd if=/var/log/syslog of=garbage count=2000
    1547+1 records in
    1547+1 records out
    792094 bytes (792 kB) copied, 0.0132542 s, 59.8 MB/s
    crowbar@d08-00-27-cf-03-a3:~$ md5sum garbage
    6f23ae4396da7ffdfcfd7d61ae7a0862  garbage`

3) authenticate, create container, create object, put all the verbose output into create_object file

    $ swift -V 2 --debug upload testcontainer garbage  2>&1 &> create_object_output

4) inspect create_object file, note proxy written to in last stanza

    DEBUG:swiftclient:REQ: curl -i https://192.168.126.3:8080/v1/AUTH_cb48955beb424f9383fb5d1e8de2628c/testcontainer/garbage -X PUT -H "X-Auth-Token: MIIMfAYJKoZ ... [snip]"

5) edit curl statement to get the file from the other proxy

note changes:
* -o is the output filename: garbage_new
* ip address of other swift-proxy
* adding -k to overlook ssl certificate issues
* removing -i so we don't get http headers in our new file
* changing -X PUT to -X GET


    crowbar@d08-00-27-0c-b0-2c:~/blah$ curl -o garbage_new -k https://192.168.126.4:8080/v1/AUTH_cb48955beb424f9383fb5d1e8de2628c/testcontainer/garbage -X GET -H "X-Auth-Token: MIIMfAYJKoZIhv

desired output:

    (none)

6) compare the new and old files:

    crowbar@d08-00-27-cf-03-a3:~$ md5sum garbage*
    6f23ae4396da7ffdfcfd7d61ae7a0862  garbage
    6f23ae4396da7ffdfcfd7d61ae7a0862  garbage_new

Same contents!

7) edit curl statement again to test that the change of host really works by creating an intentional host connect timeout

note changes:
* change ip address of swift-proxy (to a host that is not running swift-proxy)

    crowbar@d08-00-27-0c-b0-2c:~/blah$ curl -o garbage_new -k https://192.168.126.4:8080/v1/AUTH_cb48955beb424f9383fb5d1e8de2628c/testcontainer/garbage -X GET -H "X-Auth-Token: MIIMfAYJKoZIhv ... [snip]

desired output:

    curl: (7) couldn't connect to host

## extra notes, to find your swift service endpoints:

    $ keystone --os-username 'admin' --os-password 'crowbar'  --os-tenant-name admin --os-auth-url http://192.168.124.82:35357/v2.0 service-list

    | dbf1153ac0ec4f918feec60a486aaed7 |    swift    | object-store | Openstack Swift Object Store Service |

    $ keystone --os-username 'admin' --os-password 'crowbar' --os-tenant-name admin --os-auth-url http://192.168.124.82:35357/v2.0 endpoint-list

    | c58b89d2ee6642d98457912ab5ea9a9b | RegionOne | https://192.168.126.4:8080/v1/AUTH_$(tenant_id)s | https://192.168.124.84:8080/v1/AUTH_$(tenant_id)s |       https://192.168.124.84:8080/v1/       | dbf1153ac0ec4f918feec60a486aaed7 |
    | cf159ffa086f475487043db5584af158 | RegionOne | https://192.168.126.2:8080/v1/AUTH_$(tenant_id)s | https://192.168.124.82:8080/v1/AUTH_$(tenant_id)s |       https://192.168.124.82:8080/v1/       | dbf1153ac0ec4f918feec60a486aaed7 |

## New Middleware

### S3:

Supports some of Amazon’s S3 protocol, translating it to Swift, returning S3 formatted responses.

### Static Web:

serve container data as a static web site with index file and error file resolution and optional file listings.

### TempURL:

Allows the creation of URLs to provide temporary access to objects.

### FormPost

Translates a browser form post into a regular Swift object PUT.

### Domain Remap: 

This middleware will do a best-effort attempt to derive account and container names from elements in the domain name and put those derived values into the URL path (leaving the Host header unchanged).

    Non-Swift format sent to proxy from client = Middleware translates it to what the proxy understands
    container.account.storageurl/ = container.account.storageurl/path_root/account/container/object
    account.storageurl/path_root/container/object = account.storageurl/path_root/account/container/object


Also note that using container sync with remapped domain names is not advised. With container sync, you should use the true storage end points as sync destinations.

### CNAME Lookup:

Middleware that translates an unknown domain in the host header to something that ends with the configured storage_domain by looking up the given domain’s CNAME record in DNS.

    HTTP_HOST: smarty.com
    Storage_domain: dell.com
    Finds: smarty.com.dell.com  CNAME

### RateLimit:

Rate limits requests on both an Account and Container level. Limits are configurable.

Parameters:
http://docs.openstack.org/grizzly/openstack-object-storage/admin/content/configuration-for-rate-limiting.html


# HISTORICAL - Use at your own peril.



## Roles

   * swift-proxy, swift-proxy-acct - The swift proxy. The -acct variant enables swauth account management api
   * swift-storage - a role which deploys the account, container and object servers on the system, using all the available disks
   * swift-ring-compute - only a single node should have this role. It's responsible for find all the disks in all swift-storage nodes and creating/updating the 3 rings for the cluster.


## Scripts



## Parameters

The barclamp has the following parameters:

| **Name** | **Default** | **Description** |
|----------|-------------|-----------------|
| start_up_delay | 30 | A number in seconds that the chef recipe should wait to let the networks settle. |


## Testing it out

This assumes you set up using swauth and left the admin password default (to `swauth`)

    # prepare swauth (if you disabled SSL, the -A flag is not needed)
    swauth-prep -K swauth -A https://127.0.0.1:8080/auth/
    # create account a_test
    swauth-add-account -K swauth -U '.super_admin' -A https://127.0.0.1:8080/auth/ a_test 
    # in this account, create user test (password test)
    swauth-add-user -K swauth -U '.super_admin' -A https://127.0.0.1:8080/auth/ -a a_test test test
    # get authentication tokens for this user
    curl -k -D o_hdr.txt -H "X-Auth-User: a_test:test" -H "X-Auth-Key: test" https://127.0.0.1:8080/auth/v1.0/

The output of the last command will be something like: `{"storage": {"default": "local", "local": " https://192.168.124.131:8080/v1/AUTH_c0c05fb6-4d19-4b06-89d0-e58d7c325ed3" }`

The file o_hdr.txt will be created to hold the returned HTTP headers, it should look like:

    HTTP/1.1 200 OK
    X-Storage-Url: https://192.168.124.131:8080/v1/AUTH_c0c05fb6-4d19-4b06-89d0-e58d7c325ed3 
    X-Storage-Token: AUTH_tk287a53a7464d4efd9026b0c9ac97d4df
    X-Auth-Token: AUTH_tk287a53a7464d4efd9026b0c9ac97d4df
    Content-Length: 119
    Date: Wed, 25 May 2011 21:15:07 GMT

Using this information, you can continue:

    # for your convenience, store the relevant information in variables (it'll be used in many commands):
    # X-HTTP-Storage-URL: account specific URL. All subsequent actions will be directed at this base url
    url=$(grep ^X-Storage-Url o_hdr.txt | cut -d ' ' -f2 | tr -d '\r')
    # X-Auth-Token: authentication token for this user. It must be included in all future requests.
    token=$(grep ^X-Auth-Token o_hdr.txt | cut -d ' ' -f2 | tr -d '\r')
    # create container test_container (X-Auth-User header is in the format - account:user)
    curl -k -D - -H "X-Auth-Token: $token" -H "X-Auth-User: a_test:test" $url/test_container -X PUT
    # put a file into swift
    curl -k -D - -H "X-Auth-Token: $token" -H "X-Auth-User: a_test:test" $url/test_container/file -X PUT -T /path/to/local.file
    #read the file from swift
    curl -k -D - -H "X-Auth-Token: $token" -H "X-Auth-User: a_test:test" $url/test_container/file


