var builder = WebApplication.CreateBuilder(args);

// Read configuration section
var appSettings = builder.Configuration.GetSection("AppSettings");
var message = appSettings["Message"];

var app = builder.Build();

app.MapGet("/", (ILogger<Program> logger) =>
{
    logger.LogInformation("Root endpoint was called");
    return message ?? "Default Hello World from Azure App Service 🚀";
});

app.MapGet("/health", () =>
{
    return Results.Ok(new
    {
        status = "Healthy",
        timestamp = DateTime.UtcNow
    });
});

// Azure App Service compatible port binding
app.Urls.Add("http://0.0.0.0:8080");

app.Run();