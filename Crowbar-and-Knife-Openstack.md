**Of course** it doesn't work out of the box with Crowbar's Ubuntu - needs an access list to get libxslt-dev

`deb http://us.archive.ubuntu.com/ubuntu/ precise main restricted universe multiverse`

`apt-get update`

`apt-get install libxslt-dev`

`gem install knife-openstack`

OK!

Now make sure knife works:

<pre>
root@admin:/etc/apt# knife node list
  admin.crowbar.org
  d08-00-27-49-11-e3.crowbar.org
  d08-00-27-c7-e9-f4.crowbar.org
  d08-00-27-f3-ab-32.crowbar.org
</pre>
Looks good.  Hate then names.  I wish Crowbar would shove the node names down the throat of Chef.

Now, grab all that API keys and whatevers..


