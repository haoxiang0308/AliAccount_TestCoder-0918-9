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
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Set static IP configuration
  file_line { "configure_ip_${interface}":
    ensure => present,
    path   => "/etc/network/interfaces.d/${interface}",
    line   => "address ${ip_address}",
  }

  file_line { "configure_netmask_${interface}":
    ensure => present,
    path   => "/etc/network/interfaces.d/${interface}",
    line   => "netmask ${netmask}",
  }

  # Configure default gateway
  file_line { "configure_gateway":
    ensure => present,
    path   => "/etc/network/interfaces.d/${interface}",
    line   => "gateway ${gateway}",
  }

  # Configure DNS servers
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File["/etc/network/interfaces.d/${interface}"],
      File['/etc/resolv.conf'],
    ],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }
}

# Alternative implementation for systemd-networkd systems
class puppet_network_config::systemd_networkd (
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $prefix_length = 24,
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Create network configuration file for systemd-networkd
  file { "/etc/systemd/network/${interface}.network":
    ensure  => file,
    content => epp('puppet_network_config/eth.network.epp', {
      'interface'   => $interface,
      'ip_address'  => $ip_address,
      'prefix_length' => $prefix_length,
      'gateway'     => $gateway,
      'dns_servers' => $dns_servers,
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['systemd'],
    notify  => Service['systemd-networkd'],
  }

  # Ensure systemd-networkd service is running
  service { 'systemd-networkd':
    ensure => running,
    enable => true,
  }

  package { 'systemd':
    ensure => installed,
  }
}