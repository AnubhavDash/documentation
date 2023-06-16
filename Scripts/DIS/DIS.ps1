Write-Host "Choose an Option by typing the desired character (t or n) and pressing ENTER."
$userprofile = $Env:userprofile

#Ask if the consistency date check should be overridden or not
do {
    $mode = Read-Host -Prompt "Start in [T]estmode or [n]ormal?"
} until ($mode -in "tn".ToCharArray())
switch ($mode) {
    "t" {
        Write-Host "Starting Testmode"
        $bypass = "true"
        $bypass2 = Read-Host "Do you want to define all counting circles as test? [Y] for Yes, [N] for No"
        if ($bypass2 -ne "y") { $bypass2 = "false" } else { $bypass2 = "true" }
    }
    "n" {
        Write-Host "Starting Normal mode"
        $bypass = "false"
    }
    Default {
        Write-Host "Error: Not a valid Mode"
        Pause
        exit 1
    }
}
#Set location to script root
Set-Location $PSScriptRoot
Write-Host

#Get DIS jar in script root
$Daten = Get-ChildItem -Path $PSScriptRoot -Filter "data-integration-service-*.jar" | sort LastWriteTime -desc
$i = 1

#If multiple DIS are available, ask for which version shall be started
if ($Daten.Count -gt 1) {
	$array = @("")
	Write-Host "Multiple DIS-Files recognized"
	foreach ($d in $Daten) {
		$array += $d
		$datum = $d.LastWriteTime
		Write-Host "[$i] for $d - Change Date $datum"
		$i++
	}

	$version = Read-Host "Which Version do you want to start?"
    $ver = $array[$version]
}

#If there is only one, define this one to be started
else {$ver = $Daten}

#Removal of old configuration files except the created seed
Remove-Item $PSScriptRoot\target\*.* -Force -Exclude seed.txt

#Check the input files
$ech0045 = (Get-ChildItem src -Filter "eCH0045v?*.xml").Count
$ech0157 = (Get-ChildItem src -Filter "eCH0157v?*.xml").Count
$ech0159 = (Get-ChildItem src -Filter "eCH0159v?*.xml").Count
$param = (Get-ChildItem src -Filter "*param*.xml").Count
$ech015x = $ech0157 + $ech0159
$echtot = (Get-ChildItem src -Filter "*eCH*.xml").Count

if ($echtot -gt ($ech0045 + $ech015x)) {
	Read-Host "There is a eCH file that is not named correctly or not recognized. Stopping the script. To exit please press Enter"
	exit 1
}

if ($ech015x -lt 1) {
	Read-Host "There is no election or votation file present. Stopping the script. To exit please press Enter"
	exit 1
}

if ($ech0045 -lt 1) {
	Read-Host "There is no electoral register file present. Stopping the script. To exit please press Enter"
	exit 1
}

if ($param -ne 1) {
    Read-Host "There is no or multiple param.xml file. Stopping the script. To exit please press Enter"
    exit 1
}

if ($param -eq 1) {
    $ea = (cat ((Get-ChildItem src -Filter "*param*.xml").FullName) | Select-String "AuthenticationKey")
    if ($ea -like "*Year*") { "Extended Authentication is set to year of birth" } else { "Extended Authentication is set to date of birth" }
    $continue = Read-Host "Is this correct? If you want to stop, then enter [N]"
}

if ($continue -eq "n") { exit 1 }

#Starting the DIS with the parameters
Start-Process "java.exe" -ArgumentList "-Dbypass.checkConsistency.dates=$bypass -DcountingCircle.allTest=$bypass2 -Ddirect.trust.keystore.location.canton=cert\signing_keystore_canton.p12 -Ddirect.trust.keystore.password.location.canton=cert\signing_pw_canton.txt -Ddirectory.source=src -jar $ver" -NoNewWindow -Wait

#Setting new variables of the SDM
$sdm = "$PSScriptRoot\..\sdm"

#Check if the DIS has been successfully executed and read out contest name
if (!(Test-Path $PSScriptRoot\target\configuration-anonymized.xml)) {
    Read-Host "Configuration file not found. Please restart the process. Press Enter to exit"
    exit 1
}

#Create the input folder if it is not existing
If (!(Test-Path $sdm\input\)) { New-Item -ItemType directory $sdm\input | Out-Null }

#Copy the needed files for the convertion for the E-Voting system
Copy-Item $PSScriptRoot\target\configuration-anonymized.xml -Destination $sdm\input -Force

If ((Test-Path $sdm\input\configuration-anonymized.xml) -AND (Test-Path $sdm\input\encryptionParametersPayload.json)) {
    Read-Host "Event created and all files are present. Press Enter to close"
}
else { Read-Host "encryptionParameters file is missing. Please generate the parameters and restart if needed" }