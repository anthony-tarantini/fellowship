proxmox = {
  endpoint = "https://10.5.1.100:8006/"
  username = "root@pam"
  ssh_key  = "/Users/tony/.ssh/homelab/keys/proxmox"
}

s3 = {
  name     = "fellowship"
  region   = "shire"
  endpoint = "http://10.5.1.48:9000"
}

cluster = {
  region = "middle-earth"
  name = "fellowship"
  gateway = "10.2.1.1"
  ip = "10.2.1.7"
  vip = "10.2.1.6"
  ctrl = {
    humans = {
      id = 9000
      ip = "10.2.1.7"
      node = "gondor"
    }
    dwarves = {
      id = 9001
      ip = "10.2.1.8"
      node = "moria"
    }
    elves = {
      id = 9002
      ip = "10.2.1.9"
      node = "rivendell"
    }
  }
  workers = {
    aragorn = {
      id = 9100
      ip = "10.2.1.50"
      node = "gondor"
    }
    faramir = {
      id = 9101
      ip = "10.2.1.51"
      node = "gondor"
    }
    isildur = {
      id = 9102
      ip = "10.2.1.52"
      node = "gondor"
    }
    gimli = {
      id = 9200
      ip = "10.2.1.100"
      node = "moria"
    }
    durin = {
      id = 9201
      ip = "10.2.1.101"
      node = "moria"
    }
    balin = {
      id = 9202
      ip = "10.2.1.102"
      node = "moria"
    }
    legolas = {
      id = 9300
      ip = "10.2.1.150"
      node = "rivendell"
    }
    elrond = {
      id = 9301
      ip = "10.2.1.151"
      node = "rivendell"
    }
    galadriel = {
      id = 9302
      ip = "10.2.1.152"
      node = "rivendell"
    }
  }
}