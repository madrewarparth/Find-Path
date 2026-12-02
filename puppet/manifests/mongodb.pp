package { 'mongodb-org':
  ensure => installed,
}

service { 'mongod':
  ensure  => running,
  enable  => true,
  require => Package['mongodb-org'],
}
