Import-Module "$PSScriptRoot\TempTools.psm1" -Force

Describe 'Convert-Temperature' {

    It 'converts Celsius to Fahrenheit' {
        Convert-Temperature -Value 100 -From Celsius -To Fahrenheit | Should Be 212
    }

    It 'converts Fahrenheit to Celsius' {
        Convert-Temperature -Value 32 -From Fahrenheit -To Celsius | Should Be 0
    }

    It 'converts Celsius to Kelvin' {
        Convert-Temperature -Value 0 -From Celsius -To Kelvin | Should Be 273.15
    }

    It 'converts Kelvin to Celsius' {
        Convert-Temperature -Value 273.15 -From Kelvin -To Celsius | Should Be 0
    }

    It 'returns the same value when From and To are the same scale' {
        Convert-Temperature -Value 42 -From Celsius -To Celsius | Should Be 42
    }

    It 'handles negative Celsius values' {
        Convert-Temperature -Value -40 -From Celsius -To Fahrenheit | Should Be -40
    }

    It 'throws on negative Kelvin input' {
        { Convert-Temperature -Value -1 -From Kelvin -To Celsius } | Should Throw
    }
}
