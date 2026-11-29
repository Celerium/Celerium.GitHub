---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Checks/Set-GitHubCheck.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Checks
PlatyPS schema version: 2024-05-01
title: Set-GitHubCheck
---
{% raw %}

# Set-GitHubCheck

## SYNOPSIS

Update a check run

## SYNTAX

### __AllParameterSets

```
Set-GitHubCheck [-Owner] <string> [-Repo] <string> [-CheckRunId] <long> [-Name <string>]
 [-DetailsUrl <string>] [-ExternalId <string>] [-StartedAt <string>] [-Status <string>]
 [-Conclusion <string>] [-CompletedAt <string>] [-Output <Object>] [-Actions <Object[]>]
 [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCheck

## DESCRIPTION

The Set-GitHubCheck cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/check-runs/{check_run_id} endpoint (Update a check run)

Updates a check run for a specific commit in a repository.
[!NOTE]
The endpoints to manage checks only look for pushes in the repository where the check suite or check run were created.
Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array.

OAuth apps and personal access tokens (classic) cannot use this endpoint.

Endpoint: PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1
```

Invokes PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}

### EXAMPLE 2

```powershell
Set-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1 -Body @{ name = 'mighty_readme' }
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

### -Actions

Possible further actions the integrator can perform, which a user may trigger.
Each action includes a 'label', 'identifier' and 'description'.
A maximum of three actions are accepted.
To learn more about check runs and requested actions, see "Check runs and requested actions (https://docs.github.com/rest/guides/using-the-rest-api-to-interact-with-checks#check-runs-and-requested-actions)."

```yaml
Type: System.Object[]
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

### -CheckRunId

The unique identifier of the check run.

Path parameter [ check_run_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -CompletedAt

The time the check completed.
This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

Body property [ completed_at ]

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

### -Conclusion

Required if you provide 'completed_at' or a 'status' of 'completed'.
The final conclusion of the check.
Note: Providing 'conclusion' will automatically set the 'status' parameter to 'completed'.
You cannot change a check run conclusion to 'stale', only GitHub can set this.

Allowed values:
'action_required', 'cancelled', 'failure', 'neutral', 'success', 'skipped', 'stale', 'timed_out'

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

### -DetailsUrl

The URL of the integrator's site that has the full details of the check.

Body property [ details_url ]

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

### -ExternalId

A reference for the run on the integrator's system.

Body property [ external_id ]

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

### -Name

The name of the check.
For example, "code-coverage".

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

### -Output

Check runs can accept a variety of data in the 'output' object, including a 'title' and 'summary' and can optionally provide descriptive details about the run.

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

### -StartedAt

This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

Body property [ started_at ]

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

### -Status

The current status of the check run.
Only GitHub Actions can set a status of 'waiting', 'pending', or 'requested'.

Allowed values:
'queued', 'in_progress', 'completed', 'waiting', 'requested', 'pending'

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: checks/update
Category: checks / runs


## RELATED LINKS

- [](https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#update-a-check-run
https://celerium.github.io/Celerium.GitHub/site/Checks/Set-GitHubCheck.html)
- [https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#update-a-check-run
https://celerium.github.io/Celerium.GitHub/site/Checks/Set-GitHubCheck.html]()
{% endraw %}
