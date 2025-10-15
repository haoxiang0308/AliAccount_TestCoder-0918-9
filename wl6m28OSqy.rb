# Chef recipe to create a user

user 'myuser' do
  comment 'My User Account'
  uid 1234
  gid 'users'
  home '/home/myuser'
  shell '/bin/bash'
  password '$1$somehashedpassword'  # This should be a proper hash in real usage
  action :create
end

# Ensure the user's home directory is created
directory '/home/myuser' do
  owner 'myuser'
  group 'users'
  mode '0755'
  action :create
  recursive true
end