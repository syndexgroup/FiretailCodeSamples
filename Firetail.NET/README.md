# Firetail.NET samples

These samples demonstrate common Firetail.NET workflows.

## Requirements

- .NET 8 SDK or later
- The Firetail.NET SDK package (or installed via NuGet)

## Setup

### NuGet package

If you wish to use the NuGet package, build with the package version you wish to use:

```console
dotnet build -p:UseFiretailNuGet=true -p:FiretailSdkVersion=1.0.0
```

### Local SDK

Create a `lib` folder beside `Firetail.Samples.csproj`, copy `Firetail.NET.dll` and the accompanying SDK assemblies into it, and then build:

```console
dotnet build
```

To use a DLL in another location, provide its full path:

```console
dotnet build -p:FiretailSdkAssembly="C:\path\to\Firetail.NET.dll"
```