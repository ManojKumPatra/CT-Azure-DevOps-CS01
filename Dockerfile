# Build stage
FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /src

# Copy application source (note the path!)
COPY aks-dotnet-helloworld/HelloWorldApp/ aks-dotnet-helloworld/HelloWorldApp/

RUN dotnet restore aks-dotnet-helloworld/HelloWorldApp/HelloWorldApp.csproj
RUN dotnet publish aks-dotnet-helloworld/HelloWorldApp/HelloWorldApp.csproj -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:6.0
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "HelloWorldApp.dll"]