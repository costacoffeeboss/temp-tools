# Temp-Tools

A tiny PowerShell module for converting temperatures between Celsius, Fahrenheit, and Kelvin.

## Usage

```powershell
Import-Module .\TempTools.psm1

Convert-Temperature -Value 100 -From Celsius -To Fahrenheit   # 212
Convert-Temperature -Value 32 -From Fahrenheit -To Celsius    # 0
Convert-Temperature -Value 0 -From Celsius -To Kelvin         # 273.15
```

## Why?

Because everyone needs a temperature converter at least once, and this one has no dependencies.

## Running the tests

```powershell
Invoke-Pester
```
