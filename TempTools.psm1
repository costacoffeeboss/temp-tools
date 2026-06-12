function Convert-Temperature {
    <#
    .SYNOPSIS
        Converts a temperature between Celsius, Fahrenheit, and Kelvin.
    .EXAMPLE
        Convert-Temperature -Value 100 -From Celsius -To Fahrenheit
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [double]$Value,

        [Parameter(Mandatory)]
        [ValidateSet('Celsius', 'Fahrenheit', 'Kelvin')]
        [string]$From,

        [Parameter(Mandatory)]
        [ValidateSet('Celsius', 'Fahrenheit', 'Kelvin')]
        [string]$To
    )

    # Normalize to Celsius first, then convert to the target scale.
    $celsius = switch ($From) {
        'Celsius'    { $Value }
        'Fahrenheit' { ($Value - 32) * 5 / 9 }
        'Kelvin'     { $Value - 273.15 }
    }

    if ($From -eq 'Kelvin' -and $Value -lt 0) {
        throw "Kelvin temperature cannot be negative."
    }

    switch ($To) {
        'Celsius'    { $celsius }
        'Fahrenheit' { $celsius * 9 / 5 + 32 }
        'Kelvin'     { $celsius + 273.15 }
    }
}

Export-ModuleMember -Function Convert-Temperature
