---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectViewForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: New-GitHubProjectViewForOrg
---
{% raw %}

# New-GitHubProjectViewForOrg

## SYNOPSIS

Create a view for an organization-owned project

## SYNTAX

### Default (Default)

```
New-GitHubProjectViewForOrg [-Org] <string> [-ProjectNumber] <long> -Name <string> -Layout <string>
 [-Filter <string>] [-VisibleFields <long[]>] [-SortBy <Object[]>] [-GroupBy <long[]>]
 [-VerticalGroupBy <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubProjectViewForOrg [-Org] <string> [-ProjectNumber] <long> -Body <Object> [-Name <string>]
 [-Layout <string>] [-Filter <string>] [-VisibleFields <long[]>] [-SortBy <Object[]>]
 [-GroupBy <long[]>] [-VerticalGroupBy <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewProjectViewForOrg

## DESCRIPTION

The New-GitHubProjectViewForOrg cmdlet invokes the POST method of the /orgs/{org}/projectsV2/{project_number}/views endpoint (Create a view for an organization-owned project)

Create a new view in an organization-owned project.
Views allow you to customize how items in a project are displayed and filtered.

Endpoint: POST /orgs/{org}/projectsV2/{project_number}/views
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubProjectViewForOrg -Org 'github' -ProjectNumber 1 -Name 'All Issues' -Layout 'table' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/projectsV2/{project_number}/views

### EXAMPLE 2

```powershell
New-GitHubProjectViewForOrg -Org 'github' -ProjectNumber 1 -Body @{ name = 'All Issues' }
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

### -Filter

The filter query for the view.
See Filtering projects (https://docs.github.com/issues/planning-and-tracking-with-projects/customizing-views-in-your-project/filtering-projects) for more information.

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

### -GroupBy

The field IDs to group items by (horizontal grouping).
Supports a single field.
The field must support grouping; fields such as 'Title', 'Reviewers', 'Linked pull requests', 'Sub-issues progress', 'Tracked by', and 'Tracks' cannot be grouped on.

Body property [ group_by ]

```yaml
Type: System.Int64[]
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

### -Layout

The layout of the view.

Required unless -Body is used

Allowed values:
'table', 'board', 'roadmap'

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

### -Name

The name of the view.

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

### -ProjectNumber

The project's number.

Path parameter [ project_number ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SortBy

Sorting configuration for the view.
Each element is a two-element array of '[field_id, direction]' where 'direction' is '"asc"' or '"desc"'.
Supports multiple sort criteria applied in order.

Body property [ sort_by ]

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

### -VerticalGroupBy

The field IDs to use as columns in 'board' layout (vertical grouping).
Supports a single field.
The field must support grouping; fields such as 'Title', 'Reviewers', 'Linked pull requests', 'Sub-issues progress', 'Tracked by', and 'Tracks' cannot be grouped on.

Body property [ vertical_group_by ]

```yaml
Type: System.Int64[]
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

### -VisibleFields

'visible_fields' is not applicable to 'roadmap' layout views.
For 'table' and 'board' layouts, this represents the field IDs that should be visible in the view.
If not provided, the default visible fields will be used.

Body property [ visible_fields ]

```yaml
Type: System.Int64[]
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

OperationId: projects/create-view-for-org
Category: projects / views


## RELATED LINKS

- [](https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-an-organization-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectViewForOrg.html)
- [https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-an-organization-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectViewForOrg.html]()
{% endraw %}
