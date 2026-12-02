file { '/tmp/devops-verification.txt':
  ensure  => file,
  content => "FindMate DevOps - Managed by Puppet\n",
  mode    => '0644',
}
