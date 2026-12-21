FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY aps-aeccim-explorer.csproj .
RUN dotnet restore aps-aeccim-explorer.csproj
COPY . .
RUN dotnet publish aps-aeccim-explorer.csproj -c Release -o /app --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app .
ENV ASPNETCORE_URLS=http://+:5000
EXPOSE 5000
ENTRYPOINT ["dotnet", "aps-aeccim-explorer.dll"]
