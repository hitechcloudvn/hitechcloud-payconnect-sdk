# HiTechCloud Pay Connect — .NET SDK

NuGet package: `HiTechCloud.Payconnect` (.NET 8).

```csharp
using HiTechCloud.Payconnect;

var client = new PayconnectClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_PAYCONNECT_KEY"), ApiSecret = Environment.GetEnvironmentVariable("HITECHCLOUD_PAYCONNECT_SECRET") });
```

Build and test: `dotnet test tests/HiTechCloud.Payconnect.Tests`. See the repository [README](../README.md) for the full guide.
