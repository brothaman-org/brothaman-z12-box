#!/usr/bin/env bash
set -e

# Clean old artifacts if any
box_list="$(vagrant box list)"
if grep 'brothaman/z12'<<<"${box_list}"; then
  vagrant box remove brothaman/z12 --all
fi
vagrant destroy -f
rm -rf .vagrant
rm -f brothaman-z12.box
rm -f metadata.json

# Initialize Vagrant environment if missing
if [ ! -f Vagrantfile ]; then
  echo "Missing Vagrantfile, cannot continue!"
  exit 1
fi

# Bring up VM
vagrant up --provider=libvirt

# Wait for machine to fully boot
echo "Waiting 15 seconds for machine to settle..."
sleep 15

# Package the running VM
vagrant package --output brothaman-z12.box

# Generate metadata.json
ABS_PATH=$(realpath "brothaman-z12.box")

cat <<EOF > metadata.json
{
  "name": "brothaman/z12",
  "versions": [
    {
      "version": "1.0.1",
      "providers": [
        {
          "name": "libvirt",
          "url": "file://$ABS_PATH"
        }
      ]
    }
  ]
}
EOF

# Add the box properly
vagrant box add --force --name brothaman/z12 metadata.json

# Testing it
cd z12_box_test
vagrant up
vagrant ssh && vagrant destroy -f

