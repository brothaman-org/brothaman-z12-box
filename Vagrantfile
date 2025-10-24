Vagrant.configure("2") do |topconfig|
  topconfig.vm.define "brothaman_z12_build" do |config|
    config.vm.box = "generic/debian12"
    config.ssh.insert_key = false

    config.vm.provider :libvirt do |libvirt|
      libvirt.default_prefix = ""
      libvirt.uri = "qemu:///session"
      libvirt.memory = 4096
      libvirt.cpus = 4
      libvirt.qemuargs :append => ['-serial', 'pty']
    end

    config.vm.provision "shell", privileged: true, inline: <<-SHELL
      # sudo apt-get update -y
      # sudo apt-get install -y python3-pip
      # sudo pip3 install apt-mirror-updater
      # sudo apt-mirror-updater --auto-change-mirror

      sudo cp /etc/apt/sources.list /etc/apt/sources.list.bak
      # sudo sed -i 's|http://deb.debian.org/debian|http://YOUR-REGION-MIRROR/debian|g' /etc/apt/sources.list
      sudo sed -i 's|http://deb.debian.org/debian|http://ftp.tr.debian.org/debian|g' /etc/apt/sources.list

      sudo apt-get update -y
      sudo DEBIAN_FRONTEND=noninteractive apt-get dist-upgrade -y \
        -o Dpkg::Options::="--force-confdef" \
        -o Dpkg::Options::="--force-confold"
    SHELL

    config.vm.provision "shell", inline: "echo Rebooting now…", reboot: true

    config.vm.provision "shell", privileged: true, inline: <<-SHELL
      sudo sed -i 's/main/main contrib/g' /etc/apt/sources.list
      sudo apt-get update -y
      sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
        zfs-dkms zfsutils-linux
    SHELL

    config.vm.provision "shell", inline: "echo Rebooting now…", reboot: true

#    config.vm.provision "ansible" do |ansible|
#      ansible.playbook = "playbook.yml"
#      ansible.limit = "all"
#      ansible.extra_vars = {
#        "foo" => "something",
#      }
#    end
  end
end

