import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains information about the invocation,
                  function, and execution environment.
    context (object): The context object that provides information about the
                      invocation, function, and execution environment.
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        }),
        'headers': {
            'Content-Type': 'application/json',
        }
    }
    
    return response


# Example usage (this would normally be handled by AWS Lambda runtime)
if __name__ == "__main__":
    # Simulate a Lambda call
    result = lambda_handler({}, {})
    print(json.dumps(result, indent=2))