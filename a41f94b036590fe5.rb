# Chef recipe to install a package
# This is a sample recipe that installs the curl package

package 'curl' do
  action :install
end

# You can customize this recipe to install other packages by changing the package name
# For example, to install vim instead, replace 'curl' with 'vim'