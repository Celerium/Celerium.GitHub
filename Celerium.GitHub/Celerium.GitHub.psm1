<#
    Celerium.GitHub root module

    SOURCE mode  : this file dot-sources Private\**\*.ps1 then Public\**\*.ps1 & exports the public functions & aliases
    BUILT mode   : ModuleBuilder overwrites this file with the concatenated contents of Private\ & Public\, so none of
                   this code is part of the built module. All module state is created by
                   Private\ModuleSettings\Initialize-GitHubModuleState.ps1, which runs its own top level call, so source &
                   built modules initialise identically. The manifest (FunctionsToExport / AliasesToExport) controls the
                   exports of the built module.

    Importing the module never makes a network call
#>

$GitHubModuleRoot    = $PSScriptRoot
$GitHubPrivatePath   = Join-Path -Path $GitHubModuleRoot -ChildPath 'Private'
$GitHubPublicPath    = Join-Path -Path $GitHubModuleRoot -ChildPath 'Public'

# Only the un-built (source) module has the Private folder next to the root module
if (Test-Path -Path $GitHubPrivatePath -PathType Container) {

    $GitHubPrivateFiles = @(Get-ChildItem -Path $GitHubPrivatePath -Filter '*.ps1' -Recurse -File | Sort-Object -Property FullName)
    $GitHubPublicFiles  = @()
    if (Test-Path -Path $GitHubPublicPath -PathType Container) {
        $GitHubPublicFiles = @(Get-ChildItem -Path $GitHubPublicPath -Filter '*.ps1' -Recurse -File | Sort-Object -Property FullName)
    }

    # Private files are dot-sourced one by one (a few files, they use $PSScriptRoot)
    foreach ($GitHubFile in $GitHubPrivateFiles) {
        try     { . $GitHubFile.FullName }
        catch   { Write-Error -Message "Failed to import [ $($GitHubFile.FullName) ]: $($_.Exception.Message)" }
    }

    # Public files: there are over 1,200 generated functions & dot-sourcing each file takes ~10 seconds, parsing them as
    # one script block takes ~1 second. If that fails every file is dot-sourced to get accurate file & line numbers in the errors
    $GitHubLoaded = $false
    if ($GitHubPublicFiles.Count -gt 0) {
        try {
            $GitHubPublicText   = ($GitHubPublicFiles | ForEach-Object { [System.IO.File]::ReadAllText($_.FullName) }) -join [System.Environment]::NewLine
            $GitHubPublicBlock  = [scriptblock]::Create($GitHubPublicText)
            . $GitHubPublicBlock
            $GitHubLoaded = $true
        }
        catch { Write-Verbose "Bulk import failed, importing the public files one by one: $($_.Exception.Message)" }
    }
    if (-not $GitHubLoaded) {
        foreach ($GitHubFile in $GitHubPublicFiles) {
            try     { . $GitHubFile.FullName }
            catch   { Write-Error -Message "Failed to import [ $($GitHubFile.FullName) ]: $($_.Exception.Message)" }
        }
    }

    # One function per file, the file name is the function name
    $GitHubPublicFunctions = @($GitHubPublicFiles | ForEach-Object { $_.BaseName } | Where-Object { Test-Path -Path "Function:\$_" })

    Export-ModuleMember -Function $GitHubPublicFunctions -Alias '*'

}
