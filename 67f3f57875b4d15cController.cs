using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Random67f3f57875b4d15cController : ControllerBase
    {
        private readonly ILogger<Random67f3f57875b4d15cController> _logger;

        public Random67f3f57875b4d15cController(ILogger<Random67f3f57875b4d15cController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var data = new { 
                Id = Guid.NewGuid(),
                Message = "Hello from the random API controller",
                Timestamp = DateTime.UtcNow,
                RandomNumber = new Random().Next(1, 1000)
            };
            return Ok(data);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            var result = new { 
                Id = id,
                Name = $"Item {id}",
                Value = new Random().Next(1, 100),
                CreatedAt = DateTime.UtcNow
            };
            return Ok(result);
        }

        [HttpPost]
        public IActionResult Post([FromBody] DataInputModel input)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var response = new { 
                Id = new Random().Next(1, 10000),
                InputData = input,
                ProcessedAt = DateTime.UtcNow,
                Status = "Success"
            };
            
            return CreatedAtAction(nameof(Get), new { id = response.Id }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] DataInputModel input)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            var result = new { 
                Id = id,
                InputData = input,
                UpdatedAt = DateTime.UtcNow,
                Status = "Updated"
            };
            
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            // In a real application, you would delete the actual resource
            var result = new { 
                Id = id,
                DeletedAt = DateTime.UtcNow,
                Status = "Deleted"
            };
            
            return Ok(result);
        }
    }

    public class DataInputModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
        public int Value { get; set; }
        public bool IsActive { get; set; } = true;
        public DateTime CreatedDate { get; set; } = DateTime.UtcNow;
    }
}