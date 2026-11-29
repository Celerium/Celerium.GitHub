function Get-GitHubGitTag {
<#
    .SYNOPSIS
        Get a tag

    .DESCRIPTION
        The Get-GitHubGitTag cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/tags/{tag_sha} endpoint (Get a tag)

        Signature verification object

        The response will include a 'verification' object that describes the result of verifying the commit's signature. The following fields are included in the 'verification' object:

        | Name | Type | Description |
        | ---- | ---- | ----------- |
        | 'verified' | 'boolean' | Indicates whether GitHub considers the signature in this commit to be verified. |
        | 'reason' | 'string' | The reason for verified value. Possible values and their meanings are enumerated in table below. |
        | 'signature' | 'string' | The signature that was extracted from the commit. |
        | 'payload' | 'string' | The value that was signed. |
        | 'verified_at' | 'string' | The date the signature was verified by GitHub. |

        These are the possible values for 'reason' in the 'verification' object:

        | Value | Description |
        | ----- | ----------- |
        | 'expired_key' | The key that made the signature is expired. |
        | 'not_signing_key' | The "signing" flag is not among the usage flags in the GPG key that made the signature. |
        | 'gpgverify_error' | There was an error communicating with the signature verification service. |
        | 'gpgverify_unavailable' | The signature verification service is currently unavailable. |
        | 'unsigned' | The object does not include a signature. |
        | 'unknown_signature_type' | A non-PGP signature was found in the commit. |
        | 'no_user' | No user was associated with the 'committer' email address in the commit. |
        | 'unverified_email' | The 'committer' email address in the commit was associated with a user, but the email address is not verified on their account. |
        | 'bad_email' | The 'committer' email address in the commit is not included in the identities of the PGP key that made the signature. |
        | 'unknown_key' | The key that made the signature has not been registered with any user's account. |
        | 'malformed_signature' | There was an error parsing the signature. |
        | 'invalid' | The signature could not be cryptographically verified using the key whose key-id was found in the signature. |
        | 'valid' | None of the above errors applied, so the signature is considered to be verified. |

        Endpoint: GET /repos/{owner}/{repo}/git/tags/{tag_sha}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER TagSha
        The tag_sha value of the request

        Path parameter [ tag_sha ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGitTag -Owner 'octocat' -Repo 'Hello-World' -TagSha '<tag_sha>'

        Invokes GET /repos/{owner}/{repo}/git/tags/{tag_sha}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: git/get-tag
        Category: git / tags

    .LINK
        https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#get-a-tag
        https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTag.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGitTag')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TagSha,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; TagSha = 'tag_sha' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/git/tags/{tag_sha}'
            OperationId = 'git/get-tag'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
