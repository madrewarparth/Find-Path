package { ['nagios-nrpe-server', 'monitoring-plugins']:
  ensure => installed,
}

service { 'nagios-nrpe-server':
  ensure  => running,
  enable  => true,
  require => Package['nagios-nrpe-server'],
}
