---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Git/New-GitHubGitCommit.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Git
PlatyPS schema version: 2024-05-01
title: New-GitHubGitCommit
---
{% raw %}

# New-GitHubGitCommit

## SYNOPSIS

Create a commit

## SYNTAX

### Default (Default)

```
New-GitHubGitCommit [-Owner] <string> [-Repo] <string> -Message <string> -Tree <string>
 [-Parents <string[]>] [-Author <Object>] [-Committer <Object>] [-Signature <string>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubGitCommit [-Owner] <string> [-Repo] <string> -Body <Object> [-Message <string>]
 [-Tree <string>] [-Parents <string[]>] [-Author <Object>] [-Committer <Object>]
 [-Signature <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewGitCommit

## DESCRIPTION

The New-GitHubGitCommit cmdlet invokes the POST method of the /repos/{owner}/{repo}/git/commits endpoint (Create a commit)

Creates a new Git commit object (https://git-scm.com/book/en/v2/Git-Internals-Git-Objects).

Signature verification object

The response will include a 'verification' object that describes the result of verifying the commit's signature.
The following fields are included in the 'verification' object:

| Name | Type | Description |
| ---- | ---- | ----------- |
| 'verified' | 'boolean' | Indicates whether GitHub considers the signature in this commit to be verified.
|
| 'reason' | 'string' | The reason for verified value.
Possible values and their meanings are enumerated in the table below.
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

Endpoint: POST /repos/{owner}/{repo}/git/commits
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubGitCommit -Owner 'octocat' -Repo 'Hello-World' -Message 'my commit message' -Tree '827efc6d56897b048c772eb4087f854f46256132' -Body @{ key = 'value' }
```

Invokes POST /repos/{owner}/{repo}/git/commits

### EXAMPLE 2

```powershell
New-GitHubGitCommit -Owner 'octocat' -Repo 'Hello-World' -Body @{ message = 'my commit message' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Author

Information about the author of the commit.
By default, the 'author' will be the authenticated user and the current date.
See the 'author' and 'committer' object below for details.

```yaml
Type: System.Object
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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Committer

Information about the person who is making the commit.
By default, 'committer' will use the information set in 'author'.
See the 'author' and 'committer' object below for details.

```yaml
Type: System.Object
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

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Message

The commit message

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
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

### -Parents

The full SHAs of the commits that were the parents of this commit.
If omitted or empty, the commit will be written as a root commit.
For a single parent, an array of one SHA should be provided; for a merge commit, an array of more than one should be provided.

```yaml
Type: System.String[]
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

### -Signature

The PGP signature (https://en.wikipedia.org/wiki/Pretty_Good_Privacy) of the commit.
GitHub adds the signature to the 'gpgsig' header of the created commit.
For a commit signature to be verifiable by Git or GitHub, it must be an ASCII-armored detached PGP signature over the string commit as it would be written to the object database.
To pass a 'signature' parameter, you need to first manually create a valid PGP signature, which can be complicated.
You may find it easier to use the command line (https://git-scm.com/book/id/v2/Git-Tools-Signing-Your-Work) to create signed commits.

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

### -Tree

The SHA of the tree object this commit points to

Required unless -Body is used

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

OperationId: git/create-commit
Category: git / commits


## RELATED LINKS

- [](https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#create-a-commit
https://celerium.github.io/Celerium.GitHub/site/Git/New-GitHubGitCommit.html)
- [https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#create-a-commit
https://celerium.github.io/Celerium.GitHub/site/Git/New-GitHubGitCommit.html]()
{% endraw %}
