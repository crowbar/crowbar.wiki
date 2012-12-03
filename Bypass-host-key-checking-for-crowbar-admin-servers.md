If you're doing lots of builds and spinning up lots of admin servers from your development/build box, it can get annoying to have host key mismatches.  To eliminate those mismatches:

First, setup a hostname for the admin server in your `/etc/hosts`:
    192.168.124.10 admin

Then add the following to your `~/.ssh/config`:


    Host admin
       StrictHostKeyChecking no
       UserKnownHostsFile=/dev/null
