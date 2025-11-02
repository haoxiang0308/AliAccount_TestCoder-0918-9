from fastapi import FastAPI
import random
import string

app = FastAPI()

@app.post("/data")
async def receive_post_data(data: dict):
    """
    A POST endpoint that receives data and returns a success message
    """
    # Process the received data here
    response_data = {
        "message": "Data received successfully",
        "received_data": data,
        "status": "success"
    }
    return response_data

# Generate a random filename for this file
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"/workspace/{random_name}.py"

# If you want to save this exact code to a randomly named file:
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)