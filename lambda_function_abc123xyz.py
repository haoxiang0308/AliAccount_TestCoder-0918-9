def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function
    context (object): The context object passed to the Lambda function
    
    Returns:
    dict: A response object containing a success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        }
    }
    
    return response


# Example usage for testing locally (optional)
if __name__ == "__main__":
    # Simulate an event and context for local testing
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'function_version': '1.0',
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test_lambda',
        'memory_limit_in_mb': '128',
        'aws_request_id': 'c6af9ac6-7b61-11e6-9a4c-9801bbaa3431',
        'log_group_name': '/aws/lambda/test_lambda',
        'log_stream_name': '2016/11/14/[$LATEST]f2d4b2ef4f2a4f2a8f2a4f2a4f2a4f2a',
        'identity': None,
        'client_context': None
    })()
    
    result = lambda_handler(test_event, test_context)
    print(result)