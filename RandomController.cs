using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }
            
            return Summaries[id];
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            // Example POST method
            _logger.LogInformation($"Received POST request with value: {value}");
            return Ok(new { message = "Value received successfully", receivedValue = value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            // Example PUT method
            _logger.LogInformation($"Received PUT request for ID {id} with value: {value}");
            return Ok(new { message = $"Value updated for ID {id}", receivedValue = value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Example DELETE method
            _logger.LogInformation($"Received DELETE request for ID {id}");
            return Ok(new { message = $"Value deleted for ID {id}" });
        }
    }
}