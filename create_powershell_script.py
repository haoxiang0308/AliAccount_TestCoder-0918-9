import os
import random
import string
import getpass
import platform

def generate_powershell_script():
    # 获取当前用户信息
    username = getpass.getuser()
    hostname = platform.node()
    
    # 生成随机文件名
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.ps1"
    
    # PowerShell脚本内容
    ps_script_content = f'''# PowerShell script to get current user information
Write-Host "Current User Information:"
Write-Host "Username: {username}"
Write-Host "Hostname: {hostname}"
Write-Host "Current Date/Time: $(Get-Date)"

# Get additional user information
$user_info = Get-CimInstance -ClassName Win32_ComputerSystem
Write-Host "Logged on user: $($user_info.UserName)"

# Get current user details
$current_user = $env:USERNAME
Write-Host "Environment Username: $current_user"

# Get user domain if applicable
$user_domain = $env:USERDOMAIN
Write-Host "User Domain: $user_domain"
'''
    
    # 写入文件
    with open(filename, 'w') as f:
        f.write(ps_script_content)
    
    print(f"PowerShell script created: {filename}")
    return filename

if __name__ == "__main__":
    generate_powershell_script()