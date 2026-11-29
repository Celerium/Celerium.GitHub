function New-GitHubGitCommit {
<#
    .SYNOPSIS
        Create a commit

    .DESCRIPTION
        The New-GitHubGitCommit cmdlet invokes the POST method of the /repos/{owner}/{repo}/git/commits endpoint (Create a commit)

        Creates a new Git commit object (https://git-scm.com/book/en/v2/Git-Internals-Git-Objects).

        Signature verification object

        The response will include a 'verification' object that describes the result of verifying the commit's signature. The following fields are included in the 'verification' object:

        | Name | Type | Description |
        | ---- | ---- | ----------- |
        | 'verified' | 'boolean' | Indicates whether GitHub considers the signature in this commit to be verified. |
        | 'reason' | 'string' | The reason for verified value. Possible values and their meanings are enumerated in the table below. |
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

        Endpoint: POST /repos/{owner}/{repo}/git/commits
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Message
        The commit message

        Required unless -Body is used

    .PARAMETER Tree
        The SHA of the tree object this commit points to

        Required unless -Body is used

    .PARAMETER Parents
        The full SHAs of the commits that were the parents of this commit. If omitted or empty, the commit will be written as a root commit. For a single parent, an array of one SHA should be provided; for a merge commit, an array of more than one should be provided.

    .PARAMETER Author
        Information about the author of the commit. By default, the 'author' will be the authenticated user and the current date. See the 'author' and 'committer' object below for details.

    .PARAMETER Committer
        Information about the person who is making the commit. By default, 'committer' will use the information set in 'author'. See the 'author' and 'committer' object below for details.

    .PARAMETER Signature
        The PGP signature (https://en.wikipedia.org/wiki/Pretty_Good_Privacy) of the commit. GitHub adds the signature to the 'gpgsig' header of the created commit. For a commit signature to be verifiable by Git or GitHub, it must be an ASCII-armored detached PGP signature over the string commit as it would be written to the object database. To pass a 'signature' parameter, you need to first manually create a valid PGP signature, which can be complicated. You may find it easier to use the command line (https://git-scm.com/book/id/v2/Git-Tools-Signing-Your-Work) to create signed commits.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubGitCommit -Owner 'octocat' -Repo 'Hello-World' -Message 'my commit message' -Tree '827efc6d56897b048c772eb4087f854f46256132' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/git/commits

    .EXAMPLE
        New-GitHubGitCommit -Owner 'octocat' -Repo 'Hello-World' -Body @{ message = 'my commit message' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: git/create-commit
        Category: git / commits

    .LINK
        https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#create-a-commit
        https://celerium.github.io/Celerium.GitHub/site/Git/New-GitHubGitCommit.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewGitCommit')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Message,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Tree,

        [string[]]$Parents,

        [object]$Author,

        [object]$Committer,

        [string]$Signature,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Message = 'message'; Tree = 'tree'; Parents = 'parents'; Author = 'author'; Committer = 'committer'; Signature = 'signature' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/git/commits'
            OperationId = 'git/create-commit'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a commit')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
