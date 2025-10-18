from flask import Flask, jsonify
import uuid

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    data = {
        'id': str(uuid.uuid4()),
        'message': 'Hello, World!',
        'status': 'success',
        'items': ['item1', 'item2', 'item3'],
        'metadata': {
            'version': '1.0',
            'timestamp': '2023-01-01T00:00:00Z'
        }
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask JSON API!'})

if __name__ == '__main__':
    app.run(debug=True)