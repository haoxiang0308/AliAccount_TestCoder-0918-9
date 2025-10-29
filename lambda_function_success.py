def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object passed to the Lambda function.
        context: The context object passed to the Lambda function.
        
    Returns:
        A dictionary containing a success message with proper HTTP status code.
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'ok'
        }
    }
    
    return response

# Example usage (this would be handled by AWS Lambda infrastructure):
# event = {}
# context = {}
# print(lambda_handler(event, context))