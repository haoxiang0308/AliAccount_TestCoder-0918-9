import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): Runtime information about the Lambda function
    
    Returns:
    dict: A response object containing a success message
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "success"
        })
    }
    
    return response


# Example usage (optional)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    test_event = {}
    test_context = type('Context', (), {'aws_request_id': 'test-id'})()
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))