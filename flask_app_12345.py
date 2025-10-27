from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    # Generate some random data to return
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    data = {
        'id': random_id,
        'message': 'Hello from Flask!',
        'status': 'success',
        'items': [
            {'name': 'item1', 'value': 100},
            {'name': 'item2', 'value': 200},
            {'name': 'item3', 'value': 300}
        ]
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask app!'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)