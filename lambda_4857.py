import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The runtime information of the Lambda function
    
    Returns:
        dict: A response with status code 200 and success message
    """
    response = {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Success! Lambda function executed successfully.",
            "status": "OK"
        })
    }
    
    return response
