# Puppet manifest to install Apache

class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Basic configuration file for Apache
  file { '/etc/apache2/sites-available/000-default.conf':
    ensure  => file,
    content => template('apache/default_site.conf.erb'),
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

include apache_install