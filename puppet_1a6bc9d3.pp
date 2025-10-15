# Puppet manifest to install Apache web server

class apache_install {
  # Install Apache package
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  # Ensure Apache service is running and enabled
  service { 'apache2':
    ensure  => running,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    enable  => true,
    require => Package['apache2'],
  }

  # Create a basic virtual host configuration (optional)
  file { '/etc/apache2/sites-available/000-default.conf':
    ensure  => file,
    content => template('apache/default_site.conf.erb'),
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Apply the class
include apache_install