from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_json_data():
    """Route that returns JSON data"""
    data = {
        'id': random.randint(1, 100),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'success'
    }
    return jsonify(data)

@app.route('/api/users', methods=['GET'])
def get_users():
    """Another route returning JSON data"""
    users = [
        {'id': 1, 'name': 'Alice', 'email': 'alice@example.com'},
        {'id': 2, 'name': 'Bob', 'email': 'bob@example.com'},
        {'id': 3, 'name': 'Charlie', 'email': 'charlie@example.com'}
    ]
    return jsonify(users)

if __name__ == '__main__':
    app.run(debug=True)