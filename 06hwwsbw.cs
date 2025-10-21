using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from Sample Controller!",
                Timestamp = DateTime.UtcNow,
                Status = "Active"
            };

            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleData = new
            {
                Id = id,
                Name = $"Sample Item {id}",
                Description = $"This is sample item with ID {id}"
            };

            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic requestData)
        {
            if (requestData == null)
            {
                return BadRequest("Request body cannot be empty");
            }

            _logger.LogInformation("Received POST request with data: {Data}", requestData);

            var responseData = new
            {
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow,
                Data = requestData
            };

            return Ok(responseData);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic requestData)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("Received PUT request for ID {Id} with data: {Data}", id, requestData);

            var responseData = new
            {
                Message = $"Item {id} updated successfully",
                UpdatedId = id,
                Data = requestData
            };

            return Ok(responseData);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("Received DELETE request for ID {Id}", id);

            var responseData = new
            {
                Message = $"Item {id} deleted successfully",
                DeletedId = id
            };

            return Ok(responseData);
        }
    }
}