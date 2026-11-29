---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryCommit.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Commits
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryCommit
---
{% raw %}

# Get-GitHubRepositoryCommit

## SYNOPSIS

Get a commit

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryCommit [-Owner] <string> [-Repo] <string> [-Ref] <string> [-Page <long>]
 [-PerPage <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryCommit

## DESCRIPTION

The Get-GitHubRepositoryCommit cmdlet invokes the GET method of the /repos/{owner}/{repo}/commits/{ref} endpoint (Get a commit)

Returns the contents of a single commit reference.
You must have 'read' access for the repository to use this endpoint.
[!NOTE]
If there are more than 300 files in the commit diff and the default JSON media type is requested, the response will include pagination link headers for the remaining files, up to a limit of 3000 files.
Each page contains the static commit information, and the only changes are to the file listing.

This endpoint supports the following custom media types.
For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)." Pagination query parameters are not supported for these media types.

- 'application/vnd.github.diff': Returns the diff of the commit.
Larger diffs may time out and return a 5xx status code.
- 'application/vnd.github.patch': Returns the patch of the commit.
Diffs with binary data will have no 'patch' property.
Larger diffs may time out and return a 5xx status code.
- 'application/vnd.github.sha': Returns the commit's SHA-1 hash.
You can use this endpoint to check if a remote reference's SHA-1 hash is the same as your local reference's SHA-1 hash by providing the local SHA-1 reference as the ETag.

Signature verification object

The response will include a 'verification' object that describes the result of verifying the commit's signature.
The following fields are included in the 'verification' object:

| Name | Type | Description |
| ---- | ---- | ----------- |
| 'verified' | 'boolean' | Indicates whether GitHub considers the signature in this commit to be verified.
|
| 'reason' | 'string' | The reason for verified value.
Possible values and their meanings are enumerated in table below.
|
| 'signature' | 'string' | The signature that was extracted from the commit.
|
| 'payload' | 'string' | The value that was signed.
|
| 'verified_at' | 'string' | The date the signature was verified by GitHub.
|

These are the possible values for 'reason' in the 'verification' object:

| Value | Description |
| ----- | ----------- |
| 'expired_key' | The key that made the signature is expired.
|
| 'not_signing_key' | The "signing" flag is not among the usage flags in the GPG key that made the signature.
|
| 'gpgverify_error' | There was an error communicating with the signature verification service.
|
| 'gpgverify_unavailable' | The signature verification service is currently unavailable.
|
| 'unsigned' | The object does not include a signature.
|
| 'unknown_signature_type' | A non-PGP signature was found in the commit.
|
| 'no_user' | No user was associated with the 'committer' email address in the commit.
|
| 'unverified_email' | The 'committer' email address in the commit was associated with a user, but the email address is not verified on their account.
|
| 'bad_email' | The 'committer' email address in the commit is not included in the identities of the PGP key that made the signature.
|
| 'unknown_key' | The key that made the signature has not been registered with any user's account.
|
| 'malformed_signature' | There was an error parsing the signature.
|
| 'invalid' | The signature could not be cryptographically verified using the key whose key-id was found in the signature.
|
| 'valid' | None of the above errors applied, so the signature is considered to be verified.
|

Endpoint: GET /repos/{owner}/{repo}/commits/{ref}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/commits/{ref}

### EXAMPLE 2

```powershell
' -AllResults
```

Returns the items of every page

## PARAMETERS

### -Accept

The Accept header (media type) of the request
Default value: application/vnd.github+json

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ page ]

Default value: 1

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Ref

The commit reference.
Can be a commit SHA, branch name ('heads/BRANCH_NAME'), or tag name ('tags/TAG_NAME').
For more information, see "Git References (https://git-scm.com/book/en/v2/Git-Internals-Git-References)" in the Git documentation.

Path parameter [ ref ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### Objects with properties named like the path parameters can be piped to this function

{{ Fill in the Description }}

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: repos/get-commit
Category: commits / commits


## RELATED LINKS

- [](https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#get-a-commit
https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryCommit.html)
- [https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#get-a-commit
https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryCommit.html]()
{% endraw %}
