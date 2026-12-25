# LabBeacon has moved to https://docs.jbogaert.be/labbeacon/
# This old address downloads the installer from there and runs it with the same options.
& ([scriptblock]::Create((Invoke-RestMethod -UseBasicParsing -Uri 'https://docs.jbogaert.be/labbeacon/install.ps1'))) @args
