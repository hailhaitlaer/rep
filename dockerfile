# Use Windows Server base image compatible with Kubernetes / cloud services
FROM mcr.microsoft.com/windows/servercore:ltsc2022

# Optional: install dependencies (.NET, runtimes, apps)
# e.g. .NET 6 runtime
RUN powershell -Command \
    Invoke-WebRequest https://download.visualstudio.microsoft.com/download/pr/.../dotnet-runtime-6.0.exe -OutFile C:\dotnet.exe; \
    Start-Process C:\dotnet.exe -Args '/quiet' -Wait; \
    Remove-Item C:\dotnet.exe;

# copy your app
WORKDIR C:/app
COPY ./app .

# expose ports your app needs
EXPOSE 8080

# entrypoint
ENTRYPOINT ["C:\\app\\MyApp.exe"]
