using Microsoft.AspNetCore.Mvc;
using System.ComponentModel.DataAnnotations;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherForecastController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        private readonly ILogger<WeatherForecastController> _logger;

        public WeatherForecastController(ILogger<WeatherForecastController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IEnumerable<WeatherForecast> Get()
        {
            return Enumerable.Range(1, 5).Select(index => new WeatherForecast
            {
                Date = DateTime.Now.AddDays(index),
                TemperatureC = Random.Shared.Next(-20, 55),
                Summary = Summaries[Random.Shared.Next(Summaries.Length)]
            })
            .ToArray();
        }

        [HttpGet("{id}")]
        public ActionResult<WeatherForecast> Get(int id)
        {
            if (id < 1 || id > 5)
            {
                return NotFound();
            }

            var forecast = new WeatherForecast
            {
                Date = DateTime.Now.AddDays(id),
                TemperatureC = Random.Shared.Next(-20, 55),
                Summary = Summaries[Random.Shared.Next(Summaries.Length)]
            };

            return forecast;
        }

        [HttpPost]
        public ActionResult<WeatherForecast> Post([FromBody] WeatherForecastInput input)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var forecast = new WeatherForecast
            {
                Date = input.Date,
                TemperatureC = input.TemperatureC,
                Summary = input.Summary ?? Summaries[Random.Shared.Next(Summaries.Length)]
            };

            _logger.LogInformation("New weather forecast created for {Date}", input.Date);

            return CreatedAtAction(nameof(Get), new { id = 1 }, forecast);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] WeatherForecastInput input)
        {
            if (!ModelState.IsValid || id < 1)
            {
                return BadRequest(ModelState);
            }

            _logger.LogInformation("Weather forecast updated for day {Id}", id);

            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 1)
            {
                return BadRequest();
            }

            _logger.LogInformation("Weather forecast deleted for day {Id}", id);

            return NoContent();
        }
    }

    public class WeatherForecast
    {
        public DateTime Date { get; set; }
        public int TemperatureC { get; set; }
        public int TemperatureF => 32 + (int)(TemperatureC / 0.5556);
        public string? Summary { get; set; }
    }

    public class WeatherForecastInput
    {
        [Required]
        public DateTime Date { get; set; }
        
        [Range(-50, 60, ErrorMessage = "Temperature must be between -50 and 60 degrees Celsius")]
        public int TemperatureC { get; set; }
        
        [StringLength(50, ErrorMessage = "Summary cannot exceed 50 characters")]
        public string? Summary { get; set; }
    }
}