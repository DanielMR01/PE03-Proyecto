Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/focal64"

  # VM Base de Datos
  config.vm.define "mongo" do |m|
    m.vm.network "private_network", ip: "192.168.56.30"
    m.vm.provider "virtualbox" do |vb| vb.memory = "1024" end
    m.vm.provision "shell", path: "scripts/mongo.sh"
  end

  # VM Backend
  config.vm.define "backend" do |b|
    b.vm.network "private_network", ip: "192.168.56.20"
    b.vm.provider "virtualbox" do |vb| vb.memory = "1024" end
    b.vm.provision "shell", path: "scripts/backend.sh"
  end

  # VM Frontend
  config.vm.define "frontend" do |f|
    f.vm.network "private_network", ip: "192.168.56.10"
    f.vm.network "forwarded_port", guest: 80, host: 8080
    f.vm.provider "virtualbox" do |vb| vb.memory = "512" end
    f.vm.provision "shell", path: "scripts/frontend.sh"
  end
end
