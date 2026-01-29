using Microsoft.AspNetCore.Mvc;

namespace YourApp.Controllers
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

        /// <summary>
        /// GET: api/sample
        /// </summary>
        /// <returns>A list of sample items</returns>
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            _logger.LogInformation("Fetching sample items");
            return new string[] { "value1", "value2" };
        }

        /// <summary>
        /// GET: api/sample/5
        /// </summary>
        /// <param name="id">The item ID</param>
        /// <returns>A specific sample item</returns>
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            _logger.LogInformation($"Fetching sample item with ID: {id}");
            return $"value_{id}";
        }

        /// <summary>
        /// POST: api/sample
        /// </summary>
        /// <param name="value">The item to create</param>
        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            _logger.LogInformation($"Creating sample item: {value}");
            return CreatedAtAction(nameof(Get), new { id = 1 }, value);
        }

        /// <summary>
        /// PUT: api/sample/5
        /// </summary>
        /// <param name="id">The item ID</param>
        /// <param name="value">The updated item</param>
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            _logger.LogInformation($"Updating sample item with ID: {id} to {value}");
            return NoContent();
        }

        /// <summary>
        /// DELETE: api/sample/5
        /// </summary>
        /// <param name="id">The item ID</param>
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting sample item with ID: {id}");
            return NoContent();
        }
    }
}
