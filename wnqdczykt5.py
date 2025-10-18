from flask import Flask, jsonify
import datetime

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_api_data():
    """Route that returns JSON data with random information"""
    data = {
        'id': 12345,
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from a Flask route',
        'timestamp': datetime.datetime.now().isoformat(),
        'status': 'active',
        'values': [10, 20, 30, 40, 50],
        'settings': {
            'enabled': True,
            'version': '2.1.0',
            'environment': 'development'
        }
    }
    return jsonify(data)

@app.route('/health', methods=['GET'])
def health_check():
    """Health check route returning JSON status"""
    return jsonify({
        'status': 'healthy',
        'service': 'flask-json-api',
        'uptime': 'running'
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)