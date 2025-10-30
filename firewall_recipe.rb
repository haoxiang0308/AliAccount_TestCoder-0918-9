# Chef recipe to configure firewall rules
#
# This recipe sets up basic firewall rules using the firewall resource

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow loopback connections
firewall_rule 'loopback' do
  interface 'lo'
  action   :allow
end

# Deny all other incoming connections by default
firewall_rule 'deny_all_incoming' do
  action   :deny
  direction 'in'
end

# Allow all outgoing connections by default
firewall_rule 'allow_all_outgoing' do
  action   :allow
  direction 'out'
end