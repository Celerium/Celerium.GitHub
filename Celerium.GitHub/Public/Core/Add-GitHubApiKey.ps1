function Add-GitHubApiKey {
<#
    .SYNOPSIS
        Sets the GitHub token used to authenticate API calls

    .DESCRIPTION
        The Add-GitHubApiKey function stores a GitHub token (personal access token, fine-grained token, GitHub App
        installation token or OAuth token) in memory as a SecureString. The token is sent as a Bearer token with every request

        Token resolution order at request time
            1. the key stored with this function
            2. $env:GITHUB_TOKEN
            3. $env:GH_TOKEN
            4. anonymous requests (60 requests per hour per IP)

        Use a token with the minimum permissions & repository access that are required

    .PARAMETER ApiKey
        Plain text token

        If neither -ApiKey nor -ApiKeySecureString is used the function prompts for the token

    .PARAMETER ApiKeySecureString
        A SecureString object containing the token

    .EXAMPLE
        Add-GitHubApiKey

        Prompts for the token & stores it as a SecureString

    .EXAMPLE
        Add-GitHubApiKey -ApiKey 'ghp_12345'

        Converts the string to a SecureString & stores it

    .EXAMPLE
        'ghp_12345' | Add-GitHubApiKey

        The token is passed in from the pipeline

    .EXAMPLE
        Add-GitHubApiKey -ApiKeySecureString (Read-Host -AsSecureString)

        Stores an existing SecureString

    .NOTES
        Aliases: Get-GHAddApiKey

        The token is kept in memory for the current session only, use Export-GitHubModuleSettings to save it

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Add-GitHubApiKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'AsPlainText')]
    [Alias('Get-GHAddApiKey')]
    param (
        [Parameter(Mandatory = $false, ValueFromPipeline = $true, ParameterSetName = 'AsPlainText')]
        [AllowEmptyString()]
        [string]$ApiKey,

        [Parameter(Mandatory = $true, ParameterSetName = 'AsSecureString')]
        [ValidateNotNullOrEmpty()]
        [securestring]$ApiKeySecureString
    )

    begin {}

    process {

        switch ($PSCmdlet.ParameterSetName) {

            'AsPlainText' {
                if ($ApiKey) { $SecureString = ConvertTo-SecureString -String $ApiKey -AsPlainText -Force }
                else         { $SecureString = Read-Host -Prompt 'Please enter your GitHub token' -AsSecureString }
            }

            'AsSecureString' { $SecureString = $ApiKeySecureString }

        }

        if (-not $SecureString -or $SecureString.Length -eq 0) {
            Write-Error -Message 'No GitHub token was provided' -Category InvalidArgument
            return
        }

        $Script:GitHubModuleApiKey = $SecureString

        Write-Verbose 'The GitHub token was stored in memory as a SecureString'

    }

    end {}

}
