from fastapi import FastAPI

app = FastAPI()

@app.post("/data")
async def receive_post_data(data: dict):
    "
    A POST endpoint that receives data and returns a success message
    "
    # Process the received data here
    response_data = {
        "message": "Data received successfully",
        "received_data": data,
        "status": "success"
    }
    return response_data

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
