# pq-doctor Chocolatey package

Chocolatey package for [pq-doctor](https://github.com/fakiolinho/pq-doctor).
`VERIFICATION.txt` is intentionally not shipped: the package downloads the
official release archive directly and embeds no application installers.

## Build

```powershell
choco pack pq-doctor.nuspec
```

## Push

Requires a Chocolatey Community Repository API key (`choco apikey`):

```powershell
choco push pq-doctor.0.49.0.nupkg --source https://push.chocolatey.org/ --api-key $env:CHOCOLATEY_API_KEY
```
