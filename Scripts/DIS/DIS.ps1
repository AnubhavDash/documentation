# Version March 2024
# 
# Changelog
# Add mandatory directory.target property
#
# Version August 2023
# 
# Changelog
# Adding grace period setting
# Improving handling of Yes / No
#
Write-Host "Choose an Option by typing the desired character (t or n) and pressing ENTER."
$userprofile = $Env:userprofile
$arryes = @('ja', 'y', 'yes', 'j')
$arrno = @('nein', 'n', 'no')


#Ask if the consistency date check should be overridden or not
do {
    $mode = Read-Host -Prompt "Start in [T]estmode or [n]ormal?"
} until ($mode -in "tn".ToCharArray())
switch ($mode) {
    "t" {
        Write-Host "Starting Testmode"
        $bypass = "true"
        do { $bypass2 = Read-Host "Do you want to define all counting circles as test? [Y] for Yes, [N] for No" } until ($arryes.Contains($bypass2.ToLower()) -OR $arrno.Contains($bypass2.ToLower()))
        if ($arryes.Contains($bypass2.ToLower())) { $bypass2 = "true" } else { $bypass2 = "false" }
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

do {
    $grace = Read-Host "Enter [Y] if you want to keep the default 900 seconds grace period. Otherwise, set the grace period by entering a number (seconds) between 1 and 3600"
} until (($grace -In 1..3600) -OR ($arryes.Contains($grace.ToLower())))

if ($arryes.Contains($grace.ToLower())) { $graceperiod = 900 }
else { $graceperiod = $grace }

Write-Host "Grace Period set to $graceperiod"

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
    if ($ea -like "*Year*") { "Extended Authentication is set to year of birth" } 
	elseif ($ea -like "*Date*") { "Extended Authentication is set to date of birth" }
	else {
		Read-Host "No Extended Authentication found. Fix the param.xml and restart the process. Press Enter to Exit"
		exit 1
	}
	do {
		$continue = Read-Host "Enter [Y] if the extended authentication factor is correct. Otherwise stop the process by entering [N] and correct the param.xml file"
	} until ($arrno.Contains($continue.ToLower()) -OR $arryes.Contains($continue.ToLower()))	
}

if ($arrno.Contains($continue.ToLower())) { exit 1 }

#Starting the DIS with the parameters
Start-Process "java.exe" -ArgumentList "-Dauthorization.gracePeriod=$graceperiod -Dbypass.checkConsistency.dates=$bypass -DcountingCircle.allTest=$bypass2 -Ddirect.trust.keystore.location.canton=cert\signing_keystore_canton.p12 -Ddirect.trust.keystore.password.location.canton=cert\signing_pw_canton.txt -Ddirectory.source=src -Ddirectory.target=target -jar $ver" -NoNewWindow -Wait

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