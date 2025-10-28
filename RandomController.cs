using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Message = "This is a random value from the API",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Value = new Random().Next(1, 1000),
                Description = $"Random value for ID {id}"
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] InputModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var result = new { 
                Id = new Random().Next(1, 1000),
                Input = model,
                ProcessedAt = DateTime.UtcNow
            };
            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }
    }

    public class InputModel
    {
        public string? Name { get; set; }
        public int Value { get; set; }
        public DateTime Date { get; set; } = DateTime.UtcNow;
    }
}