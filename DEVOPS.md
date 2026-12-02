# FindMate - DevOps Implementation

## Project Overview
FindMate is a campus lost and found application
deployed on AWS EC2 using DevOps practices.

## Technology Stack
- AWS EC2
- Terraform
- Puppet
- Ubuntu 22.04 LTS
- Python and Flask
- Gunicorn
- Nginx
- MongoDB
- Nagios Core
- NRPE
- Git and GitHub

## Infrastructure Architecture
Two AWS EC2 instances are used:
1. Application Server: Flask, Gunicorn, Nginx,
   MongoDB, Puppet and NRPE.
2. Monitoring Server: Nagios Core and Apache2.

## Terraform
Terraform manages the imported EC2 instances
and their dedicated security groups.

Verification commands:
    terraform init
    terraform validate
    terraform plan

The final Terraform plan reported no changes.

## Puppet Configuration Management
Available manifests:
- dependencies.pp
- mongodb.pp
- nrpe.pp
- deployment.pp
- test.pp

Puppet manages application dependencies,
service configuration and deployment resources.

Deployment verification:
    sudo puppet apply deployment.pp --detailed-exitcodes

Exit code 0 indicates no configuration changes.

## Application Deployment
Nginx acts as a reverse proxy for Gunicorn.
Gunicorn listens on localhost port 8000.
MongoDB listens on localhost port 27017.
The application is managed through systemd.

Health verification:
    curl -fsS http://localhost/health

## Monitoring
Nagios and NRPE monitor:
- HTTP application health
- Gunicorn processes
- CPU load
- Disk usage
- SSH connectivity
- Network availability

Final observed dashboard status:
14 out of 14 monitored services were healthy.

## Performance Testing
ApacheBench was used to test the local health endpoint.

| Requests | Concurrency | Requests/sec | Failed |
|----------|-------------|--------------|--------|
| 1000     | 10          | 1217.05      | 0      |
| 5000     | 50          | 1272.72      | 0      |
| 10000    | 100         | 1253.10      | 0      |

Total requests tested: 16000.
Total failed requests: 0.

These results represent local health endpoint
performance, not full application capacity.

## Security
- Dedicated AWS security groups
- Restricted SSH access
- SSH key-based authentication
- Disabled direct root SSH login
- Localhost-only database and Gunicorn access
- Protected environment configuration
- Sensitive files excluded from Git

## Validation Results
- Terraform infrastructure consistency: Passed
- Puppet idempotency: Passed
- Configuration drift correction: Passed
- Application failure detection: Passed
- Application recovery detection: Passed
- Server reboot and persistence: Passed
- MongoDB connectivity: Passed
- Nagios swap persistence: Passed

## Limitations and Future Improvements
- Configure HTTPS using TLS certificates.
- Configure external email notification delivery.
- Implement automated CI/CD pipelines.
- Validate a complete fresh infrastructure rebuild.
- Parameterize environment-specific configuration.

Existing infrastructure was not destroyed during
verification. Some initial installation and monitoring
configuration steps require manual setup.

## Sensitive Files
Private keys, environment credentials, Terraform
state and variable files must not be committed.
