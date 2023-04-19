#Setting up environment
Set-Location $PSScriptRoot
${env:sdm.workspace}='..\'
$encpath = "$PSScriptRoot\..\sdm\input"

#Ask for seed and create seed.txt with the entered value
$seed = Read-Host "Please enter the seed"
Set-Content -Path $PSScriptRoot\target\seed.txt -Value $seed

#Remove former generated files
if (Test-Path $PSScriptRoot\output) {Remove-Item $PSScriptRoot\output\*}

#Get the jar and start the process
$ccpt = (Get-ChildItem -Path $PSScriptRoot -Filter "config-cryptographic-parameters-tool-*.jar").Name
Start-Process "java.exe" -ArgumentList "-jar $ccpt -genEncryptionParametersAndPrimes -seed_path target\seed.txt -out output" -Wait -NoNewWindow

#Copy the generated encryption parameters to the sdm\config folder
if (!(Test-Path $encpath)) { New-Item -Path $encpath -ItemType "directory" | Out-Null }
Copy-Item $PSScriptRoot\output\encryptionParametersPayload.json -Destination $encpath -Force

Read-Host "Generation successful. Press enter to close"