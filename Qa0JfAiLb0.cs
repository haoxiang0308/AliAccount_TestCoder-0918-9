using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        private readonly ILogger<SampleDataController> _logger;

        public SampleDataController(ILogger<SampleDataController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new { 
                Id = new Random().Next(1, 100), 
                Name = "Sample Data",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleData = new { 
                Id = id, 
                Name = $"Sample Data {id}",
                Value = new Random().NextDouble() 
            };
            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST request received with data: {@Data}", data);
            
            var response = new { 
                Success = true, 
                Message = "Data received successfully",
                ProcessedAt = DateTime.UtcNow
            };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("PUT request received for ID {Id} with data: {@Data}", id, data);
            
            var response = new { 
                Success = true, 
                Message = $"Data for ID {id} updated successfully",
                UpdatedAt = DateTime.UtcNow
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation("DELETE request received for ID {Id}", id);
            
            var response = new { 
                Success = true, 
                Message = $"Item with ID {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };
            return Ok(response);
        }
    }
}