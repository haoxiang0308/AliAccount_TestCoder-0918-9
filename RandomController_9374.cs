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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var data = new
            {
                Message = "This is a randomly generated controller",
                Timestamp = DateTime.UtcNow,
                RandomValue = new Random().Next(1, 100)
            };
            
            return Ok(data);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var data = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = "This is a randomly generated item"
            };
            
            return Ok(data);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            _logger.LogInformation("Post method called with value: {Value}", value);
            
            var response = new
            {
                Success = true,
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            _logger.LogInformation("Put method called for id: {Id} with value: {Value}", id, value);
            
            var response = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                UpdatedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("Delete method called for id: {Id}", id);
            
            var response = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }
    }
}