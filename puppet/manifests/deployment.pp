file { '/etc/systemd/system/findmate.service':
  ensure  => file,
  owner   => 'root',
  group   => 'root',
  mode    => '0644',
  content => "[Unit]
Description=FindMate Gunicorn Application
After=network.target mongod.service
Requires=mongod.service

[Service]
User=ubuntu
Group=ubuntu
WorkingDirectory=/home/ubuntu/Find-Path
EnvironmentFile=/home/ubuntu/Find-Path/.env
ExecStart=/home/ubuntu/Find-Path/venv/bin/gunicorn --workers 2 --bind 127.0.0.1:8000 app:app
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
",
  notify => Exec['systemd-reload'],
}

exec { 'systemd-reload':
  command     => '/usr/bin/systemctl daemon-reload',
  refreshonly => true,
  notify      => Service['findmate'],
}

service { 'findmate':
  ensure  => running,
  enable  => true,
  require => Exec['systemd-reload'],
}

file { '/etc/nginx/sites-available/findmate':
  ensure  => file,
  notify  => Exec['nginx-config-test'],
  content => 'server {
    listen 80 default_server;
    server_name _;
    client_max_body_size 5M;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
',
}

file { '/etc/nginx/sites-enabled/default':
  ensure => absent,
  notify => Exec['nginx-config-test'],
}

file { '/etc/nginx/sites-enabled/findmate':
  ensure  => link,
  target  => '/etc/nginx/sites-available/findmate',
  require => File['/etc/nginx/sites-available/findmate'],
  notify  => Exec['nginx-config-test'],
}

exec { 'nginx-config-test':
  command     => '/usr/sbin/nginx -t',
  refreshonly => true,
  require     => [
    File['/etc/nginx/sites-enabled/default'],
    File['/etc/nginx/sites-enabled/findmate'],
  ],
  notify      => Service['nginx'],
}

service { 'nginx':
  ensure  => running,
  enable  => true,
  require => Exec['nginx-config-test'],
}
