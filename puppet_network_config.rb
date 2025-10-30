# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  $network_interface = 'eth0'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']
  
  # Configure network interface
  exec { "configure_network_interface":
    command => "/sbin/ifconfig ${network_interface} ${ip_address} netmask ${netmask}",
    onlyif  => "/sbin/ifconfig ${network_interface} | grep -q 'inet addr:${ip_address}'",
  }
  
  # Set up routing
  exec { "set_gateway":
    command => "/sbin/route add default gw ${gateway}",
    onlyif  => "/sbin/route -n | grep -q '${gateway}'",
  }
  
  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet/dns.erb'),
    require => Exec['configure_network_interface'],
  }
  
  # Network service management
  service { 'network':
    ensure  => running,
    enable  => true,
    require => [Exec['configure_network_interface'], File['/etc/resolv.conf']],
  }
}