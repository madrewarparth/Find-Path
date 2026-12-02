package { ['git', 'python3', 'python3-pip', 'python3-venv', 'nginx', 'curl', 'gnupg']:
  ensure => installed,
}

service { 'nginx':
  ensure  => running,
  enable  => true,
  require => Package['nginx'],
}
