function New-GitHubGitTag {
<#
    .SYNOPSIS
        Create a tag object

    .DESCRIPTION
        The New-GitHubGitTag cmdlet invokes the POST method of the /repos/{owner}/{repo}/git/tags endpoint (Create a tag object)

        Note that creating a tag object does not create the reference that makes a tag in Git. If you want to create an annotated tag in Git, you have to do this call to create the tag object, and then create (https://docs.github.com/rest/git/refs#create-a-reference) the 'refs/tags/[tag]' reference. If you want to create a lightweight tag, you only have to create (https://docs.github.com/rest/git/refs#create-a-reference) the tag reference - this call would be unnecessary.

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

        Endpoint: POST /repos/{owner}/{repo}/git/tags
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Tag
        The tag's name. This is typically a version (e.g., "v0.0.1").

        Required unless -Body is used

    .PARAMETER Message
        The tag message.

        Required unless -Body is used

    .PARAMETER Object
        The SHA of the git object this is tagging.

        Required unless -Body is used

    .PARAMETER Type
        The type of the object we're tagging. Normally this is a 'commit' but it can also be a 'tree' or a 'blob'.

        Required unless -Body is used

        Allowed values:
        'commit', 'tree', 'blob'

    .PARAMETER Tagger
        An object with information about the individual creating the tag.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubGitTag -Owner 'octocat' -Repo 'Hello-World' -Tag 'v0.0.1' -Message 'initial version' -Object 'c3d0be41ecbe669545ee3e94d31ed9a4bc91ee3c' -Type 'commit' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/git/tags

    .EXAMPLE
        New-GitHubGitTag -Owner 'octocat' -Repo 'Hello-World' -Body @{ tag = 'v0.0.1' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: git/create-tag
        Category: git / tags

    .LINK
        https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#create-a-tag-object
        https://celerium.github.io/Celerium.GitHub/site/Git/New-GitHubGitTag.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewGitTag')]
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
        [string]$Tag,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Message,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Object,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('commit', 'tree', 'blob')]
        [string]$Type,

        [object]$Tagger,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Tag = 'tag'; Message = 'message'; Object = 'object'; Type = 'type'; Tagger = 'tagger' }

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
            Path        = '/repos/{owner}/{repo}/git/tags'
            OperationId = 'git/create-tag'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a tag object')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
