#
# Single source of truth for the PowerShell modules needed to build, test, & document Celerium.GitHub
#
# Used by build/Install-Prerequisites.ps1 (install & -CheckOnly validation) & the GitHub Actions workflows
# (the module cache key is a hash of this file). Every module is pinned to an exact version so that local
# builds & CI builds are identical. Update the versions here & nowhere else
#
# Versions verified as the latest stable releases on the PowerShell Gallery on 2026-11-22
#

@{

    Modules = @(

        @{ Name = 'Pester';                         RequiredVersion = '6.2.0';  Purpose = 'Unit, build, & quality tests' }
        @{ Name = 'PSScriptAnalyzer';               RequiredVersion = '1.25.0'; Purpose = 'Static code analysis' }
        @{ Name = 'ModuleBuilder';                  RequiredVersion = '3.2.18'; Purpose = 'Builds the single file module' }
        @{ Name = 'Microsoft.PowerShell.PlatyPS';   RequiredVersion = '1.0.3';  Purpose = 'Markdown help generation (replaces the legacy platyPS module)' }

    )

}
