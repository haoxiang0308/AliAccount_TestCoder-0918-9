# Recipe to install a package using Chef
#
# This recipe installs a package using the package resource

package 'curl' do
  action :install
end

# Additional example with conditional installation
package 'vim' do
  action :install
  not_if { ::File.exist?('/usr/bin/vim') }
end