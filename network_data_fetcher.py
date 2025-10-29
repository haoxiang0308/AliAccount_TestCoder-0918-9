import asyncio
import aiohttp
import json
import random
import string
from datetime import datetime
import os

# 注意：需要先安装aiofiles: pip install aiofiles
try:
    import aiofiles
except ImportError:
    print("aiofiles not found. Please install it using: pip install aiofiles")
    import sys
    sys.exit(1)

async def fetch_and_save_network_data(url):
    """
    异步函数：获取网络数据并保存到随机命名的.dart文件中
    """
    try:
        print(f'Fetching data from: {url}')
        
        # 使用aiohttp进行异步网络请求
        async with aiohttp.ClientSession() as session:
            async with session.get(url) as response:
                if response.status == 200:
                    data = await response.text()
                    
                    # 解析JSON数据并添加时间戳
                    try:
                        json_data = json.loads(data)
                        result = {
                            'url': url,
                            'timestamp': datetime.now().isoformat(),
                            'data': json_data
                        }
                        data = json.dumps(result, indent=2)
                    except json.JSONDecodeError:
                        # 如果响应不是JSON格式，则直接使用原始数据
                        result = {
                            'url': url,
                            'timestamp': datetime.now().isoformat(),
                            'data': data
                        }
                        data = json.dumps(result, indent=2)
                else:
                    raise Exception(f'Failed to load data: {response.status}')
        
        # 生成随机文件名
        random_filename = generate_random_filename()
        
        # 保存数据到文件
        async with aiofiles.open(random_filename, 'w', encoding='utf-8') as f:
            await f.write(data)
        
        print(f'Data saved to: {random_filename}')
        return random_filename
        
    except Exception as e:
        print(f'Error occurred: {e}')
        raise

def generate_random_filename():
    """
    生成随机文件名
    """
    chars = string.ascii_letters + string.digits
    random_string = ''.join(random.choice(chars) for _ in range(10))
    return f'{random_string}_data.dart'

# 为了使用aiofiles，需要安装该库
# pip install aiofiles

async def main():
    print('Starting network data fetcher...')
    
    try:
        # 示例URL
        url = 'https://jsonplaceholder.typicode.com/posts/1'
        
        # 获取网络数据并保存到随机命名的.dart文件
        filename = await fetch_and_save_network_data(url)
        
        print(f'Successfully saved network data to: {filename}')
    except Exception as e:
        print(f'Failed to fetch and save network data: {e}')

# 运行异步主函数
if __name__ == '__main__':
    asyncio.run(main())