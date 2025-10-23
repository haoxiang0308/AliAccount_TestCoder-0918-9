# Puppet manifest to install Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    require => Package['apache2'],
  }

  # Basic virtual host configuration
  file { '/etc/apache2/sites-available/000-default.conf':
    ensure  => file,
    content => template('apache/default_site.conf.erb'),
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Apply the class
include apache_install