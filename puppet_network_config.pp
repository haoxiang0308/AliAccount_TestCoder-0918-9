# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = $facts['networking']['primary']
  $ipaddress = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_gateway']

  # Manage network configuration file
  file { '/etc/network/interfaces':
    ensure  => file,
    content => template('puppet_network_config/interfaces.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['networking'],
    notify  => Exec['restart_network'],
  }

  # Restart network service after changes
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Install necessary network packages
  package { 'networking':
    ensure => installed,
  }

  # Manage DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Define a network interface resource
define network_interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Enum['static', 'dhcp'] $method = 'static'
) {
  # Create interface configuration
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => epp('puppet_network_config/interface.epp', {
      'interface_name' => $name,
      'ipaddress'     => $ipaddress,
      'netmask'       => $netmask,
      'gateway'       => $gateway,
      'method'        => $method,
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['networking'],
    notify  => Exec["restart_interface_${name}"],
  }

  # Restart specific interface after changes
  exec { "restart_interface_${name}":
    command     => "/sbin/ifdown ${name} && /sbin/ifup ${name}",
    refreshonly => true,
  }
}