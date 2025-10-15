import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The runtime information of the Lambda function
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create the success message
    success_message = {
        "message": "Success! The Lambda function executed correctly.",
        "status": "OK"
    }
    
    # Return the response in the required format for API Gateway
    return {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json',
        },
        'body': json.dumps(success_message)
    }