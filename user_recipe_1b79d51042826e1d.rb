# Chef recipe to create a user
user 'newuser' do
  comment 'New User Account'
  home '/home/newuser'
  shell '/bin/bash'
  action :create
end
