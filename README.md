# pq-doctor Chocolatey package

Chocolatey package for [pq-doctor](https://github.com/fakiolinho/pq-doctor).

## Build

```powershell
choco pack pq-doctor.nuspec
```

## Push

Requires a Chocolatey Community Repository API key (`choco apikey`):

```powershell
choco push pq-doctor.0.27.0.nupkg --source https://push.chocolatey.org/ --api-key $env:CHOCOLATEY_API_KEY
```
