def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object containing information about the triggering event
        context: The context object containing runtime information
        
    Returns:
        dict: A response object with a success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'success'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response