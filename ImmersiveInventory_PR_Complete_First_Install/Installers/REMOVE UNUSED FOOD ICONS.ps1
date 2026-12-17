param([string]$GameDir='G:\steam\steamapps\common\Grand Theft Auto V')
$ErrorActionPreference='Stop'
$gameRoot=[IO.Path]::GetFullPath($GameDir)
if(!(Test-Path -LiteralPath (Join-Path $gameRoot 'GTA5.exe'))){throw 'Choose your GTA V Legacy folder using -GameDir.'}
$images=[IO.Path]::GetFullPath((Join-Path $gameRoot 'plugins\ImmersiveInventory\images'))
foreach($name in @('fries.png','pizza_ham.png','pizza_ham_slice.png','sprunk.png','WEAPON_BREAD.png')){
 $target=[IO.Path]::GetFullPath((Join-Path $images $name))
 if([IO.Path]::GetDirectoryName($target) -ne $images){throw 'Unexpected icon path'}
 if(Test-Path -LiteralPath $target -PathType Leaf){Remove-Item -LiteralPath $target;Write-Output "Removed $name"}
}
Write-Output 'Unused food icons removed. Other icons and saved inventory were not modified.'
