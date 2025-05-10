#!/usr/bin/env pwsh

[CmdletBinding()]
param (
	[Parameter(Mandatory)]
	[ValidateSet('Success', 'MintDate', 'MintSummary', 'WinDate', 'WinSummary')]
	[string]
	$Task,

	[Parameter()]
	[int]
	$TestCount
)

function Invoke-Shields {
	param ([string] $File, [string] $Color, [string] $Text, [string] $Label)
	$Text = [uri]::EscapeDataString($Text)
	$Label = [uri]::EscapeDataString($Label)
	Invoke-WebRequest `
		-OutFile $File `
		-Uri "https://img.shields.io/badge/$Text-$Color`?style=flat-square&label=$Label"
}

$location = Get-Location
Set-Location $PSScriptRoot

switch ($Task) {
	'Success' {
		Invoke-Shields 'success.svg' '238636' 'Sikeres'
	}
	'MintDate' {
		Invoke-Shields 'mint-date.svg' '9e6a03' ([datetime]::Now.ToString('yyyy. MM. dd.')) 'Ellenőrzés dátuma'
	}
	'MintSummary' {
		Invoke-Shields 'mint-summary.svg' '238636' "$TestCount / $TestCount" 'Sikeres tesztek'
	}
	'WinDate' {
		Invoke-Shields 'win11-date.svg' '9e6a03' ([datetime]::Now.ToString('yyyy. MM. dd.')) 'Ellenőrzés dátuma'
	}
	'WinSummary' {
		Invoke-Shields 'win11-summary.svg' '238636' "$TestCount / $TestCount" 'Sikeres tesztek'
	}
}

Set-Location $location
