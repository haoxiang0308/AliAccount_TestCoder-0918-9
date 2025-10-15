def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message
    """
    # Create a response object
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'ok'
        }
    }
    
    return response