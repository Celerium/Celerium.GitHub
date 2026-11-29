<#
.NOTES
    NAME: Naming.ps1
    Type: PowerShell

.SYNOPSIS
    Naming & text helper functions for build\New-PublicFunctions.ps1

.DESCRIPTION
    Dot-sourced by New-PublicFunctions.ps1. Contains the rules that turn OpenAPI names into PowerShell
    function, alias, & parameter names, & the help text sanitizer

    This file only defines functions, running it does nothing
#>

#Requires -Version 7.0

function ConvertTo-PascalCase {
    param ([string]$Text)

    $Parts = @($Text -split '[^A-Za-z0-9]+' | Where-Object { $_ })
    -join ($Parts | ForEach-Object { $_.Substring(0, 1).ToUpperInvariant() + $_.Substring(1) })
}

function ConvertTo-SingularWord {
    # Singularizes the last word of a kebab-case prefix, ies -> y, a trailing s is removed unless it ends in ss or us
    param ([string]$Word)

    if ($Word -match 'ies$')    { return ($Word -replace 'ies$', 'y') }
    if ($Word -match '(ss|us)$') { return $Word }
    if ($Word -match 's$')      { return ($Word -replace 's$', '') }
    return $Word
}

function Get-PrefixWord {
    param (
        [string]$Prefix,
        [hashtable]$PrefixOverrides,
        [string[]]$PrefixKeep
    )

    if ($PrefixOverrides.ContainsKey($Prefix)) { return $PrefixOverrides[$Prefix] }
    if ($PrefixKeep -contains $Prefix)         { return (ConvertTo-PascalCase -Text $Prefix) }

    $Parts = @($Prefix -split '-')
    $Parts[$Parts.Count - 1] = ConvertTo-SingularWord -Word $Parts[$Parts.Count - 1]
    return (ConvertTo-PascalCase -Text ($Parts -join '-'))
}

function Get-FunctionNoun {
    # Operation id 'repos/list-for-org' + method GET -> 'RepositoryForOrg'
    param (
        [string]$OperationId,
        [string]$Method,
        [hashtable]$PrefixOverrides,
        [string[]]$PrefixKeep,
        [hashtable]$StripVerbs,
        [switch]$NoCollapse
    )

    $Prefix, $Action = $OperationId -split '/', 2
    if (-not $Action) { $Action = '' }

    $Words      = @($Action -split '-' | Where-Object { $_ })
    $Verbs      = @($StripVerbs[$Method])
    $StripCount = 0

    # Longest verb first so create-or-update wins over create
    foreach ($Verb in ($Verbs | Sort-Object { ($_ -split '-').Count } -Descending)) {
        $VerbWords = @($Verb -split '-')
        if ($Words.Count -ge $VerbWords.Count -and (($Words[0..($VerbWords.Count - 1)] -join '-') -eq $Verb)) { $StripCount = $VerbWords.Count; break }
    }

    $RestWords = @(if ($StripCount -lt $Words.Count) { $Words[$StripCount..($Words.Count - 1)] })
    $PrefixWord = Get-PrefixWord -Prefix $Prefix -PrefixOverrides $PrefixOverrides -PrefixKeep $PrefixKeep

    # Collapse a repeated prefix: 'actions/get-actions-cache-retention-limit' -> Actions + CacheRetentionLimit, not ActionsActionsCache...
    # Only the exact prefix word(s) are dropped, singular & plural forms of the last word are treated as equal
    $Collapsed = $false
    if (-not $NoCollapse) {
        $PrefixParts = @([regex]::Matches($PrefixWord, '[A-Z][a-z0-9]*') | ForEach-Object { $_.Value.ToLowerInvariant() })
        if ($PrefixParts.Count -gt 0 -and $RestWords.Count -ge $PrefixParts.Count) {
            $IsRepeat = $true
            foreach ($PartIndex in 0..($PrefixParts.Count - 1)) {
                $Expected = $PrefixParts[$PartIndex]
                $Actual   = $RestWords[$PartIndex].ToLowerInvariant()
                if ($PartIndex -eq ($PrefixParts.Count - 1)) {
                    $Expected = ConvertTo-SingularWord -Word $Expected
                    $Actual   = ConvertTo-SingularWord -Word $Actual
                }
                if ($Expected -ne $Actual) { $IsRepeat = $false; break }
            }
            if ($IsRepeat) {
                $Collapsed = $true
                $RestWords = @(if ($RestWords.Count -gt $PrefixParts.Count) { $RestWords[$PrefixParts.Count..($RestWords.Count - 1)] })
            }
        }
    }

    $Rest = if ($RestWords.Count) { ConvertTo-PascalCase -Text ($RestWords -join '-') } else { '' }

    [PSCustomObject]@{
        Noun    = $PrefixWord + $Rest
        Collapsed = $Collapsed
        Action  = $Action
        Stripped = ($StripCount -gt 0)
        StrippedVerb = if ($StripCount) { ($Words[0..($StripCount - 1)] -join '-') } else { '' }
    }
}

function Get-FunctionAlias {
    # Get-GitHubRepository -> Get-GHRepository, New-GitHubRepository -> Get-GHNewRepository
    param ([string]$FunctionName)

    $Verb, $Noun = $FunctionName -split '-', 2
    $Noun = $Noun -replace '^GitHub', ''
    if ($Verb -eq 'Get') { return "Get-GH$Noun" }
    return "Get-GH$Verb$Noun"
}

function ConvertTo-ParameterName {
    # per_page -> PerPage, labels[] -> Labels
    param ([string]$SpecName)

    $Name = ConvertTo-PascalCase -Text $SpecName
    if ($Name -notmatch '^[A-Za-z]') { $Name = "P$Name" }
    return $Name
}

function ConvertTo-HelpText {
    # Strips markdown & html and makes the text safe for a comment based help block (ASCII only, no #> )
    param ([string]$Text)

    if (-not $Text) { return '' }

    $Text = $Text -replace "`r", ''
    $Text = $Text -replace '(?i)<br\s*/?>', "`n"
    $Text = $Text -replace '(?i)</?(p|li|ul|ol|div|h\d|pre|table|tr|thead|tbody|details|summary|blockquote)(\s[^>]*)?/?>', "`n"
    $Text = $Text -replace '(?i)</?(b|i|u|a|span|code|strong|em|td|th|kbd|sup|sub)(\s[^>]*)?/?>', ''
    $Text = $Text -replace '&nbsp;', ' ' -replace '&lt;', '<' -replace '&gt;', '>' -replace '&quot;', '"' -replace '&#39;', "'" -replace '&amp;', '&'

    # Markdown: links, emphasis, code fences, headings, blockquotes, list bullets
    $Text = [regex]::Replace($Text, '!?\[([^\]]*)\]\(([^)\s]+)(?:\s+"[^"]*")?\)', { param($Match) if ($Match.Groups[1].Value) { "$($Match.Groups[1].Value) ($($Match.Groups[2].Value))" } else { $Match.Groups[2].Value } })
    $Text = $Text -replace '(\*\*|__)(.+?)\1', '$2'
    $Text = $Text -replace '(?m)^\s*```\w*\s*$', ''
    $Text = $Text -replace '(?m)^\s{0,3}#{1,6}\s+', ''
    $Text = $Text -replace '(?m)^\s*>\s?', ''
    $Text = $Text -replace '(?m)^(\s*)[*+]\s+', '$1- '

    # Typographic characters
    $Text = $Text -replace '[\u2018\u2019]', "'" -replace '[\u201C\u201D]', '"' -replace '[\u2013\u2014]', '-' -replace '\u2026', '...' -replace '\u00A0', ' ' -replace '\u2022', '-'
    $Text = $Text -replace '[^\x00-\x7F]', '?'
    $Text = $Text -replace '#>', '# >' -replace '<#', '< #'
    $Text = $Text -replace '`', "'"
    $Text = $Text -replace '\t', ' '

    $Lines = foreach ($Line in ($Text -split "`n")) {
        $Line = $Line.TrimEnd() -replace '(?<=\S)\s{2,}', ' '
        $Line = $Line.Trim()
        # A leading .WORD would be read as a help keyword
        $Line -replace '^\.(?=[A-Za-z])', 'Note: .'
    }

    $Result = [System.Collections.Generic.List[string]]::new()
    foreach ($Line in $Lines) {
        if ($Line -eq '' -and ($Result.Count -eq 0 -or $Result[$Result.Count - 1] -eq '')) { continue }
        $Result.Add($Line)
    }
    while ($Result.Count -gt 0 -and $Result[$Result.Count - 1] -eq '') { $Result.RemoveAt($Result.Count - 1) }

    return ($Result -join "`n")
}

function Format-HelpBlock {
    param ([string]$Text, [int]$Indent = 8)

    $Pad = ' ' * $Indent
    (($Text -split "`n") | ForEach-Object { if ($_ -eq '') { '' } else { $Pad + $_ } }) -join "`n"
}

function ConvertTo-SingleQuoted {
    # PowerShell single quoted string literal, ASCII only
    param ([string]$Text)

    if ($Text -match '[^\x20-\x7E]') { throw "Non printable or non ASCII text can not be written to generated code: [ $Text ]" }
    "'" + ($Text -replace "'", "''") + "'"
}

function Get-OrdinalSortedItem {
    # Culture independent, stable sort so that output is identical on every platform
    param (
        [object[]]$Items,
        [scriptblock]$Key = { $_ }
    )

    $Index = 0
    $Keyed = foreach ($Item in $Items) { [PSCustomObject]@{ Key = [string]($Item | ForEach-Object -Process $Key); Index = $Index++; Item = $Item } }
    $List  = [System.Collections.Generic.List[object]]::new()
    $List.AddRange(@($Keyed))
    $List.Sort([System.Comparison[object]] {
        param($A, $B)
        $Result = [string]::CompareOrdinal($A.Key, $B.Key)
        if ($Result -ne 0) { $Result } else { $A.Index.CompareTo($B.Index) }
    })
    $List | ForEach-Object { $_.Item }
}
function Add-ApiVersionToUrl {
    # https://docs.github.com/rest/repos/repos#anchor -> https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#anchor
    param ([string]$Url, [string]$ApiVersion)

    if (-not $Url) { return '' }
    $Base, $Fragment = $Url -split '#', 2
    $Result = "$Base$(if ($Base.Contains('?')) { '&' } else { '?' })apiVersion=$ApiVersion"
    if ($Fragment) { $Result += "#$Fragment" }
    return $Result
}
