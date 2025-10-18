# Chef recipe for installing a package
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install other packages as needed
# For example, to install multiple packages:
#
# %w[git vim curl wget].each do |pkg|
#   package pkg do
#     action :install
#   end
# end