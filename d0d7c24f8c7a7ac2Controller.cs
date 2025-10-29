using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class d0d7c24f8c7a7ac2Controller : ControllerBase
    {
        private readonly ILogger<d0d7c24f8c7a7ac2Controller> _logger;

        public d0d7c24f8c7a7ac2Controller(ILogger<d0d7c24f8c7a7ac2Controller> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Message = "Hello from Random Controller", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Message = $"Item with ID {id}", 
                Value = new Random().NextDouble() 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            _logger.LogInformation("d0d7c24f8c7a7ac2Controller.Post called with data");

            var result = new { 
                Success = true, 
                ReceivedAt = DateTime.UtcNow,
                Data = data
            };
            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            _logger.LogInformation($"d0d7c24f8c7a7ac2Controller.Put called for ID {id}");

            var result = new { 
                Success = true, 
                UpdatedId = id,
                Data = data
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            _logger.LogInformation($"d0d7c24f8c7a7ac2Controller.Delete called for ID {id}");

            var result = new { 
                Success = true, 
                DeletedId = id,
                Message = $"Item {id} was deleted"
            };
            return Ok(result);
        }
    }
}