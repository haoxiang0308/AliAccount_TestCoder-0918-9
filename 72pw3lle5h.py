from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    sample_data = {
        'message': 'Hello, this is JSON data from Flask!',
        'status': 'success',
        'data': {
            'id': 123,
            'name': 'Sample Data',
            'items': ['item1', 'item2', 'item3'],
            'metadata': {
                'created_at': '2023-01-01',
                'updated_at': '2023-10-29'
            }
        }
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Flask app with JSON route is running!'})

if __name__ == '__main__':
    # Run the Flask app
    app.run(debug=True, host='0.0.0.0', port=5000)