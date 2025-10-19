# A Puppet class for network configuration
class puppet_network_config (
  # Parameters for network configuration
  String $interface = 'eth0',
  String $ip_address = '192.168.1.10',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  Optional[String] $hostname = undef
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

  # Ensure network manager package is installed
  package { 'network-manager':
    ensure => installed,
  }

  # Manage the networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => File["/etc/network/interfaces.d/${interface}"],
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp',
      { 'dns_servers' => $dns_servers }
    ),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hostname if provided
  if $hostname {
    file { '/etc/hostname':
      ensure  => file,
      content => "${hostname}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Update hosts file
    host { $hostname:
      ip => $ip_address,
    }
  }
}

# Define resource for individual network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask,
  $gateway = undef,
  $method = 'static'
) {
  # Create interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => inline_template("
auto <%= @name %>
iface <%= @name %> inet <%= @method %>
    address <%= @ip_address %>
    netmask <%= @netmask %>
    <% if @gateway -%>
    gateway <%= @gateway %>
    <% end -%>
"),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}