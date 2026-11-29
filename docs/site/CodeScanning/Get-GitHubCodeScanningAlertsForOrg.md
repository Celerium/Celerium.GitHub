---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAlertsForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CodeScanning
PlatyPS schema version: 2024-05-01
title: Get-GitHubCodeScanningAlertsForOrg
---
{% raw %}

# Get-GitHubCodeScanningAlertsForOrg

## SYNOPSIS

List code scanning alerts for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCodeScanningAlertsForOrg [-Org] <string> [-ToolName <string>] [-ToolGuid <string>]
 [-Before <string>] [-After <string>] [-Page <long>] [-PerPage <long>] [-Direction <string>]
 [-State <string>] [-Sort <string>] [-Severity <string>] [-Assignees <string>] [-AllResults]
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCodeScanningAlertsForOrg

## DESCRIPTION

The Get-GitHubCodeScanningAlertsForOrg cmdlet invokes the GET method of the /orgs/{org}/code-scanning/alerts endpoint (List code scanning alerts for an organization)

Lists code scanning alerts for the default branch for all eligible repositories in an organization.
Eligible repositories are repositories that are owned by organizations that you own or for which you are a security manager.
For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

The authenticated user must be an owner or security manager for the organization to use this endpoint.

OAuth app tokens and personal access tokens (classic) need the 'security_events' or 'repo's cope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

Endpoint: GET /orgs/{org}/code-scanning/alerts
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCodeScanningAlertsForOrg -Org 'github'
```

Invokes GET /orgs/{org}/code-scanning/alerts

### EXAMPLE 2

```powershell
Get-GitHubCodeScanningAlertsForOrg -Org 'github' -AllResults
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

### -After

A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers).
If specified, the query only searches for results after this cursor.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ after ]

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

### -Assignees

Filter alerts by assignees.
Provide a comma-separated list of user handles (e.g., 'octocat' or 'octocat,hubot').
Use '*' to list alerts with at least one assignee or 'none' to list alerts with no assignees.

Query parameter [ assignees ]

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

### -Before

A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers).
If specified, the query only searches for results before this cursor.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ before ]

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

### -Direction

The direction to sort the results by.

Query parameter [ direction ]

Default value: desc

Allowed values:
'asc', 'desc'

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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

### -Severity

If specified, only code scanning alerts with this severity will be returned.

Query parameter [ severity ]

Allowed values:
'critical', 'high', 'medium', 'low', 'warning', 'note', 'error'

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

### -Sort

The property by which to sort the results.

Query parameter [ sort ]

Default value: created

Allowed values:
'created', 'updated'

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

### -State

If specified, only code scanning alerts with this state will be returned.

Query parameter [ state ]

Allowed values:
'open', 'closed', 'dismissed', 'fixed'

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

### -ToolGuid

The GUID of a code scanning tool.
Only results by this tool will be listed.
Note that some code scanning tools may not include a GUID in their analysis data.
You can specify the tool by using either 'tool_guid' or 'tool_name', but not both.

Query parameter [ tool_guid ]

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

### -ToolName

The name of a code scanning tool.
Only results by this tool will be listed.
You can specify the tool by using either 'tool_name' or 'tool_guid', but not both.

Query parameter [ tool_name ]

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

OperationId: code-scanning/list-alerts-for-org
Category: code-scanning / code-scanning


## RELATED LINKS

- [](https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAlertsForOrg.html)
- [https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAlertsForOrg.html]()
{% endraw %}
