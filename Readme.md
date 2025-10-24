# Builds `brothaman/z12` Vagrant Box

>**NOTE**: Uses the `vagrant package` command instead of packer (overkill)

Just run build.sh to start a `debian/bookworm64` box and provision it to run brothaman with zfs.
The akarasulu.nested collection roles are used to provision some parts.

## TODO

No time to embelish right now. Just need a local box that works to prevent having to rebuild every time.

Add more and automate:

* bumping the box version
* uploading to vagrant cloud
* add trixie too
* append the base box name like sidecar-bookworm64 etc
* parallelize and build multiple boxes at the same time
* make it work on macos and windows

