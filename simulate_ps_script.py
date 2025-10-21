import os
import random
import string

def generate_random_filename():
    """Generate a random filename similar to PowerShell's GetRandomFileName()"""
    # Generate a random string of 8 characters
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"{random_part}.txt"

def get_mock_processes():
    """Create a mock list of processes similar to what Get-Process would return"""
    processes = [
        "ProcessName            Id      CPU        Memory",
        "---------            --      ---        ------",
        "systemd                 1    0.000   100000000",
        "kthreadd                2    0.000    50000000",
        "ksoftirqd/0             3    0.000    20000000",
        "rcu_gp                  4    0.000    15000000",
        "bash                 1000    0.123   120000000",
        "python               1001    0.456   200000000",
        "sshd                 1002    0.789   180000000",
        "nginx                1003    1.234   250000000",
        "mysql                1004    2.345   500000000",
        "docker               1005    1.111   300000000",
        "apache               1006    0.987   220000000",
        "redis-server         1007    0.654   180000000"
    ]
    return "\n".join(processes)

# Generate random filename
random_filename = generate_random_filename()

# Get mock process list
process_list = get_mock_processes()

# Write to file
with open(random_filename, 'w') as f:
    f.write(process_list)

print(f"Process list saved to: {random_filename}")