# ===========================
# Build stage
# ===========================
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy csproj first (for better caching)
COPY src/HelloWorldApp/HelloWorldApp.csproj ./HelloWorldApp/

# Restore dependencies
RUN dotnet restore ./HelloWorldApp/HelloWorldApp.csproj

# Copy the remaining source code
COPY src/HelloWorldApp ./HelloWorldApp

# Build and publish
RUN dotnet publish ./HelloWorldApp/HelloWorldApp.csproj -c Release -o /app/publish --no-restore

# ===========================
# Runtime stage
# ===========================
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app

COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "HelloWorldApp.dll"]