# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
  
  # Set static IP configuration
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    mode    => '0644',
    owner   => 'root',
    group   => 'root',
    content => "TYPE=Ethernet
BOOTPROTO=static
DEFROUTE=yes
PEERDNS=yes
PEERROUTES=yes
IPV4_FAILURE_FATAL=no
IPV6INIT=yes
IPV6_AUTOCONF=yes
IPV6_DEFROUTE=yes
NAME=${interface}
UUID=${interface}-static
DEVICE=${interface}
ONBOOT=yes
IPADDR=${ip_address}
NETMASK=${netmask}
GATEWAY=${gateway}
DNS1=${dns_servers[0]}
DNS2=${dns_servers[1]}",
  }
  
  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [File["/etc/network/interfaces.d/${interface}"], File["/etc/sysconfig/network-scripts/ifcfg-${interface}"]],
  }
  
  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }
  
  # Configure DNS resolver
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver ${dns_servers[0]}
nameserver ${dns_servers[1]}
search localdomain",
    require => Package['network-manager'],
  }
}

# Define resource to manage individual network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask = '255.255.255.0',
  $gateway = undef,
  $mtu = 1500
) {
  # Interface-specific configuration
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure => file,
    mode   => '0644',
    owner  => 'root',
    group  => 'root',
    content => "TYPE=Ethernet
BOOTPROTO=static
NAME=${name}
DEVICE=${name}
ONBOOT=yes
IPADDR=${ip_address}
NETMASK=${netmask}
MTU=${mtu}
${empty($gateway) ? '' : "GATEWAY=${gateway}"}",
  }
  
  service { 'networking':
    enable => true,
    ensure => running,
    subscribe => File["/etc/sysconfig/network-scripts/ifcfg-${name}"],
  }
}