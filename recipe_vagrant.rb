# Recipe to install a package using Chef
# This recipe installs the 'git' package as an example

package 'git' do
  action :install
end