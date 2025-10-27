# A Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $::networking['interfaces'].keys[0] || 'eth0',
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = false
) {
  
  # Configure network interface based on parameters
  if $dhcp {
    # Configure interface for DHCP
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('puppet_network_config/dhcp_interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  } else {
    # Configure static IP address
    if $ip_address and $netmask {
      file { "/etc/network/interfaces.d/${interface}":
        ensure  => file,
        content => template('puppet_network_config/static_interface.erb'),
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        require => Package['network-manager'],
        notify  => Service['networking'],
      }
    }
  }

  # Configure gateway if specified
  if $gateway {
    file { '/etc/network/interfaces.d/gateway':
      ensure  => file,
      content => template('puppet_network_config/gateway.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Configure DNS servers if specified
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => template('puppet_network_config/dns.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      Package['network-manager'],
    ],
  }

  # Ensure network manager package is installed
  package { 'network-manager':
    ensure => installed,
  }
}

# Example usage of the class:
# class { 'puppet_network_config':
#   ip_address  => '192.168.1.100',
#   netmask     => '255.255.255.0',
#   gateway     => '192.168.1.1',
#   dns_servers => ['8.8.8.8', '8.8.4.4'],
#   dhcp        => false,
# }