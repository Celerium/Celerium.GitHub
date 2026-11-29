---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAddCollaborator.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Collaborators
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryAddCollaborator
---
{% raw %}

# Set-GitHubRepositoryAddCollaborator

## SYNOPSIS

Add a repository collaborator

## SYNTAX

### __AllParameterSets

```
Set-GitHubRepositoryAddCollaborator [-Owner] <string> [-Repo] <string> [-Username] <string>
 [-Permission <string>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryAddCollaborator

## DESCRIPTION

The Set-GitHubRepositoryAddCollaborator cmdlet invokes the PUT method of the /repos/{owner}/{repo}/collaborators/{username} endpoint (Add a repository collaborator)

Add a user to a repository with a specified level of access.
If the repository is owned by an organization, this API does not add the user to the organization - a user that has repository access without being an organization member is called an "outside collaborator" (if they are not an Enterprise Managed User) or a "repository collaborator" if they are an Enterprise Managed User.
These users are exempt from some organization policies - see "Adding outside collaborators to repositories (https://docs.github.com/organizations/managing-user-access-to-your-organizations-repositories/managing-outside-collaborators/adding-outside-collaborators-to-repositories-in-your-organization)" to learn more about these collaborator types.

This endpoint triggers notifications (https://docs.github.com/github/managing-subscriptions-and-notifications-on-github/about-notifications).

Adding an outside collaborator may be restricted by enterprise and organization administrators.
For more information, see "Enforcing repository management policies in your enterprise (https://docs.github.com/admin/policies/enforcing-policies-for-your-enterprise/enforcing-repository-management-policies-in-your-enterprise#enforcing-a-policy-for-inviting-outside-collaborators-to-repositories)" and "Setting permissions for adding outside collaborators (https://docs.github.com/organizations/managing-organization-settings/setting-permissions-for-adding-outside-collaborators)" for organization settings.

For more information on permission levels, see "Repository permission levels for an organization (https://docs.github.com/github/setting-up-and-managing-organizations-and-teams/repository-permission-levels-for-an-organization#permission-levels-for-repositories-owned-by-an-organization)".
There are restrictions on which permissions can be granted to organization members when an organization base role is in place.
In this case, the role being given must be equal to or higher than the org base permission.
Otherwise, the request will fail with:

Cannot assign {member} permission of {role name}

Note that, if you choose not to pass any parameters, you'll need to set 'Content-Length' to zero when calling out to this endpoint.
For more information, see "HTTP method (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#http-method)."

The invitee will receive a notification that they have been invited to the repository, which they must accept or decline.
They may do this via the notifications page, the email they receive, or by using the API (https://docs.github.com/rest/collaborators/invitations).

For Enterprise Managed Users, this endpoint does not send invitations - these users are automatically added to organizations and repositories.
Enterprise Managed Users can only be added to organizations and repositories within their enterprise.

Updating an existing collaborator's permission level

The endpoint can also be used to change the permissions of an existing collaborator without first removing and re-adding the collaborator.
To change the permissions, use the same endpoint and pass a different 'permission' parameter.
The response will be a '204', with no other indication that the permission level changed.

Rate limits

You are limited to sending 50 invitations to a repository per 24 hour period.
Note there is no limit if you are inviting organization members to an organization repository.

Endpoint: PUT /repos/{owner}/{repo}/collaborators/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryAddCollaborator -Owner 'octocat' -Repo 'Hello-World' -Username 'octocat'
```

Invokes PUT /repos/{owner}/{repo}/collaborators/{username}

### EXAMPLE 2

```powershell
Set-GitHubRepositoryAddCollaborator -Owner 'octocat' -Repo 'Hello-World' -Username 'octocat' -Body @{ permission = 'triage' }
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

### -Permission

The permission to grant the collaborator.
Only valid on organization-owned repositories.
We accept the following permissions to be set: 'pull', 'triage', 'moderate', 'push', 'maintain', 'admin' and you can also specify a custom repository role name, if the owning organization has defined any.

Default value: push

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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

OperationId: repos/add-collaborator
Category: collaborators / collaborators


## RELATED LINKS

- [](https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#add-a-repository-collaborator
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAddCollaborator.html)
- [https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#add-a-repository-collaborator
https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAddCollaborator.html]()
{% endraw %}
