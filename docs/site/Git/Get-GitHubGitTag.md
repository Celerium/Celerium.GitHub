---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTag.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Git
PlatyPS schema version: 2024-05-01
title: Get-GitHubGitTag
---
{% raw %}

# Get-GitHubGitTag

## SYNOPSIS

Get a tag

## SYNTAX

### __AllParameterSets

```
Get-GitHubGitTag [-Owner] <string> [-Repo] <string> [-TagSha] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHGitTag

## DESCRIPTION

The Get-GitHubGitTag cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/tags/{tag_sha} endpoint (Get a tag)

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

Endpoint: GET /repos/{owner}/{repo}/git/tags/{tag_sha}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes GET /repos/{owner}/{repo}/git/tags/{tag_sha}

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

### -TagSha

The tag_sha value of the request

Path parameter [ tag_sha ]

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

OperationId: git/get-tag
Category: git / tags


## RELATED LINKS

- [](https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#get-a-tag
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTag.html)
- [https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#get-a-tag
https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitTag.html]()
{% endraw %}
