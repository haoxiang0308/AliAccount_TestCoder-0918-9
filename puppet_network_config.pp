# A Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Set static IP configuration
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    content => "TYPE=Ethernet
BOOTPROTO=static
NAME=${interface}
DEVICE=${interface}
ONBOOT=yes
IPADDR=${ip_address}
NETMASK=${netmask}
GATEWAY=${gateway}
DNS1=${dns_servers[0]}
DNS2=${dns_servers[1]}",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-scripts'],
    notify  => Service['network'],
  }

  # Ensure network service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [Package['network-manager'], File["/etc/network/interfaces.d/${interface}"]],
  }

  # Manage DNS resolver configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver ${dns_servers[0]}
nameserver ${dns_servers[1]}
search localdomain",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Example usage of the class
# class { 'puppet_network_config':
#   interface   => 'eth0',
#   ip_address  => '10.0.0.10',
#   netmask     => '255.255.255.0',
#   gateway     => '10.0.0.1',
#   dns_servers => ['1.1.1.1', '1.0.0.1'],
# }