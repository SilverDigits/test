
$signFile = Join-Path $PSScriptRoot test.txt
$signKey = Join-Path $PSScriptRoot test.pub

$signFile = $signFile.Replace("\","/")
$signKey = $signKey.Replace("\","/")
Write-Host "File: $signFile"
Write-Host "Key:  $signKey"

ssh-keygen -Y sign -n git -f $signKey -U $signFile
