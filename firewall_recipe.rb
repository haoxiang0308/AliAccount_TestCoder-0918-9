# Chef Recipe to Configure Firewall Rules

# Using the built-in iptables_rule resource or a firewall cookbook
# This example uses the popular 'firewall' cookbook approach

# Allow SSH
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  action   :allow
end

# Allow HTTP
firewall_rule 'http' do
  port     80
  protocol :tcp
  action   :allow
end

# Allow HTTPS
firewall_rule 'https' do
  port     443
  protocol :tcp
  action   :allow
end

# Allow specific internal network
firewall_rule 'internal_network' do
  source   '192.168.0.0/16'
  protocol :tcp
  action   :allow
end

# Default policy to drop all other traffic
firewall_rule 'default_deny' do
  action :reject
end

# Alternative approach using iptables directly
# Execute iptables commands for more complex rules
execute 'configure_custom_firewall_rule' do
  command "iptables -A INPUT -p tcp --dport 8080 -j ACCEPT"
  not_if "iptables -C INPUT -p tcp --dport 8080 -j ACCEPT 2>/dev/null"
  notifies :restart, 'service[iptables]', :delayed
end

# Restart firewall service after changes
service 'iptables' do
  action :nothing
  supports restart: true
end