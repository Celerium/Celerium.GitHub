function Set-GitHubOrganization {
<#
    .SYNOPSIS
        Update an organization

    .DESCRIPTION
        The Set-GitHubOrganization cmdlet invokes the PATCH method of the /orgs/{org} endpoint (Update an organization)

        [!WARNING]
        Closing down notice: GitHub will replace and discontinue 'members_allowed_repository_creation_type' in favor of more granular permissions. The new input parameters are 'members_can_create_public_repositories', 'members_can_create_private_repositories' for all organizations and 'members_can_create_internal_repositories' for organizations associated with an enterprise account using GitHub Enterprise Cloud or GitHub Enterprise Server 2.20+. For more information, see the blog post (https://developer.github.com/changes/2019-12-03-internal-visibility-changes).
        [!WARNING]
        Closing down notice: Code security product enablement for new repositories through the organization API is closing down. Please use code security configurations (https://docs.github.com/rest/code-security/configurations#set-a-code-security-configuration-as-a-default-for-an-organization) to set defaults instead. For more information on setting a default security configuration, see the changelog (https://github.blog/changelog/2024-07-09-sunsetting-security-settings-defaults-parameters-in-the-organizations-rest-api/).

        Updates the organization's profile and member privileges.

        The authenticated user must be an organization owner to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' or 'repo' scope to use this endpoint.

        Endpoint: PATCH /orgs/{org}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER BillingEmail
        Billing email address. This address is not publicized.

        Body property [ billing_email ]

    .PARAMETER Company
        The company name.

    .PARAMETER Email
        The publicly visible email address.

    .PARAMETER TwitterUsername
        The Twitter username of the company.

        Body property [ twitter_username ]

    .PARAMETER Location
        The location.

    .PARAMETER Name
        The shorthand name of the company.

    .PARAMETER Description
        The description of the company. The maximum size is 160 characters.

    .PARAMETER HasOrganizationProjects
        Whether an organization can use organization projects.

        Body property [ has_organization_projects ]

    .PARAMETER HasRepositoryProjects
        Whether repositories that belong to the organization can use repository projects.

        Body property [ has_repository_projects ]

    .PARAMETER DefaultRepositoryPermission
        Default permission level members have for organization repositories.

        Body property [ default_repository_permission ]

        Default value: read

        Allowed values:
        'read', 'write', 'admin', 'none'

    .PARAMETER MembersCanCreateRepositories
        Whether of non-admin organization members can create repositories. Note: A parameter can override this parameter. See 'members_allowed_repository_creation_type' in this table for details.

        Body property [ members_can_create_repositories ]

    .PARAMETER MembersCanCreateInternalRepositories
        Whether organization members can create internal repositories, which are visible to all enterprise members. You can only allow members to create internal repositories if your organization is associated with an enterprise account using GitHub Enterprise Cloud or GitHub Enterprise Server 2.20+. For more information, see "Restricting repository creation in your organization (https://docs.github.com/github/setting-up-and-managing-organizations-and-teams/restricting-repository-creation-in-your-organization)" in the GitHub Help documentation.

        Body property [ members_can_create_internal_repositories ]

    .PARAMETER MembersCanCreatePrivateRepositories
        Whether organization members can create private repositories, which are visible to organization members with permission. For more information, see "Restricting repository creation in your organization (https://docs.github.com/github/setting-up-and-managing-organizations-and-teams/restricting-repository-creation-in-your-organization)" in the GitHub Help documentation.

        Body property [ members_can_create_private_repositories ]

    .PARAMETER MembersCanCreatePublicRepositories
        Whether organization members can create public repositories, which are visible to anyone. For more information, see "Restricting repository creation in your organization (https://docs.github.com/github/setting-up-and-managing-organizations-and-teams/restricting-repository-creation-in-your-organization)" in the GitHub Help documentation.

        Body property [ members_can_create_public_repositories ]

    .PARAMETER MembersAllowedRepositoryCreationType
        Specifies which types of repositories non-admin organization members can create. 'private' is only available to repositories that are part of an organization on GitHub Enterprise Cloud.
        Note: This parameter is closing down and will be removed in the future. Its return value ignores internal repositories. Using this parameter overrides values set in 'members_can_create_repositories'. See the parameter deprecation notice in the operation description for details.

        Body property [ members_allowed_repository_creation_type ]

        Allowed values:
        'all', 'private', 'none'

    .PARAMETER MembersCanCreatePages
        Whether organization members can create GitHub Pages sites. Existing published sites will not be impacted.

        Body property [ members_can_create_pages ]

    .PARAMETER MembersCanCreatePublicPages
        Whether organization members can create public GitHub Pages sites. Existing published sites will not be impacted.

        Body property [ members_can_create_public_pages ]

    .PARAMETER MembersCanCreatePrivatePages
        Whether organization members can create private GitHub Pages sites. Existing published sites will not be impacted.

        Body property [ members_can_create_private_pages ]

    .PARAMETER MembersCanForkPrivateRepositories
        Whether organization members can fork private organization repositories.

        Body property [ members_can_fork_private_repositories ]

    .PARAMETER WebCommitSignoffRequired
        Whether contributors to organization repositories are required to sign off on commits they make through GitHub's web interface.

        Body property [ web_commit_signoff_required ]

    .PARAMETER Blog
        The blog value of the request

    .PARAMETER AdvancedSecurityEnabledForNewRepositories
        Endpoint closing down notice. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead.

        Whether GitHub Advanced Security is automatically enabled for new repositories and repositories transferred to this organization.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        You can check which security and analysis features are currently enabled by using a 'GET /orgs/{org}' request.

        Body property [ advanced_security_enabled_for_new_repositories ]

        This property is deprecated

    .PARAMETER DependabotAlertsEnabledForNewRepositories
        Endpoint closing down notice. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead.

        Whether Dependabot alerts are automatically enabled for new repositories and repositories transferred to this organization.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        You can check which security and analysis features are currently enabled by using a 'GET /orgs/{org}' request.

        Body property [ dependabot_alerts_enabled_for_new_repositories ]

        This property is deprecated

    .PARAMETER DependabotSecurityUpdatesEnabledForNewRepositories
        Endpoint closing down notice. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead.

        Whether Dependabot security updates are automatically enabled for new repositories and repositories transferred to this organization.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        You can check which security and analysis features are currently enabled by using a 'GET /orgs/{org}' request.

        Body property [ dependabot_security_updates_enabled_for_new_repositories ]

        This property is deprecated

    .PARAMETER DependencyGraphEnabledForNewRepositories
        Endpoint closing down notice. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead.

        Whether dependency graph is automatically enabled for new repositories and repositories transferred to this organization.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        You can check which security and analysis features are currently enabled by using a 'GET /orgs/{org}' request.

        Body property [ dependency_graph_enabled_for_new_repositories ]

        This property is deprecated

    .PARAMETER SecretScanningEnabledForNewRepositories
        Endpoint closing down notice. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead.

        Whether secret scanning is automatically enabled for new repositories and repositories transferred to this organization.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        You can check which security and analysis features are currently enabled by using a 'GET /orgs/{org}' request.

        Body property [ secret_scanning_enabled_for_new_repositories ]

        This property is deprecated

    .PARAMETER SecretScanningPushProtectionEnabledForNewRepositories
        Endpoint closing down notice. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead.

        Whether secret scanning push protection is automatically enabled for new repositories and repositories transferred to this organization.

        To use this parameter, you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        You can check which security and analysis features are currently enabled by using a 'GET /orgs/{org}' request.

        Body property [ secret_scanning_push_protection_enabled_for_new_repositories ]

        This property is deprecated

    .PARAMETER SecretScanningPushProtectionCustomLink
        If 'secret_scanning_push_protection_custom_link_enabled' is true, the URL that will be displayed to contributors who are blocked from pushing a secret.

        Body property [ secret_scanning_push_protection_custom_link ]

    .PARAMETER DeployKeysEnabledForRepositories
        Controls whether or not deploy keys may be added and used for repositories in the organization.

        Body property [ deploy_keys_enabled_for_repositories ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganization -Org 'github'

        Invokes PATCH /orgs/{org}

    .EXAMPLE
        Set-GitHubOrganization -Org 'github' -Body @{ billing_email = 'mona@github.com' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/update
        Category: orgs / orgs

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#update-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganization.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningEnabledForNewRepositories')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningPushProtectionEnabledForNewRepositories')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningPushProtectionCustomLink')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$BillingEmail,

        [string]$Company,

        [string]$Email,

        [string]$TwitterUsername,

        [string]$Location,

        [string]$Name,

        [string]$Description,

        [switch]$HasOrganizationProjects,

        [switch]$HasRepositoryProjects,

        [ValidateSet('read', 'write', 'admin', 'none')]
        [string]$DefaultRepositoryPermission,

        [switch]$MembersCanCreateRepositories,

        [switch]$MembersCanCreateInternalRepositories,

        [switch]$MembersCanCreatePrivateRepositories,

        [switch]$MembersCanCreatePublicRepositories,

        [ValidateSet('all', 'private', 'none')]
        [string]$MembersAllowedRepositoryCreationType,

        [switch]$MembersCanCreatePages,

        [switch]$MembersCanCreatePublicPages,

        [switch]$MembersCanCreatePrivatePages,

        [switch]$MembersCanForkPrivateRepositories,

        [switch]$WebCommitSignoffRequired,

        [string]$Blog,

        [switch]$AdvancedSecurityEnabledForNewRepositories,

        [switch]$DependabotAlertsEnabledForNewRepositories,

        [switch]$DependabotSecurityUpdatesEnabledForNewRepositories,

        [switch]$DependencyGraphEnabledForNewRepositories,

        [switch]$SecretScanningEnabledForNewRepositories,

        [switch]$SecretScanningPushProtectionEnabledForNewRepositories,

        [string]$SecretScanningPushProtectionCustomLink,

        [switch]$DeployKeysEnabledForRepositories,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ BillingEmail = 'billing_email'; Company = 'company'; Email = 'email'; TwitterUsername = 'twitter_username'; Location = 'location'; Name = 'name'; Description = 'description'; HasOrganizationProjects = 'has_organization_projects'; HasRepositoryProjects = 'has_repository_projects'; DefaultRepositoryPermission = 'default_repository_permission'; MembersCanCreateRepositories = 'members_can_create_repositories'; MembersCanCreateInternalRepositories = 'members_can_create_internal_repositories'; MembersCanCreatePrivateRepositories = 'members_can_create_private_repositories'; MembersCanCreatePublicRepositories = 'members_can_create_public_repositories'; MembersAllowedRepositoryCreationType = 'members_allowed_repository_creation_type'; MembersCanCreatePages = 'members_can_create_pages'; MembersCanCreatePublicPages = 'members_can_create_public_pages'; MembersCanCreatePrivatePages = 'members_can_create_private_pages'; MembersCanForkPrivateRepositories = 'members_can_fork_private_repositories'; WebCommitSignoffRequired = 'web_commit_signoff_required'; Blog = 'blog'; AdvancedSecurityEnabledForNewRepositories = 'advanced_security_enabled_for_new_repositories'; DependabotAlertsEnabledForNewRepositories = 'dependabot_alerts_enabled_for_new_repositories'; DependabotSecurityUpdatesEnabledForNewRepositories = 'dependabot_security_updates_enabled_for_new_repositories'; DependencyGraphEnabledForNewRepositories = 'dependency_graph_enabled_for_new_repositories'; SecretScanningEnabledForNewRepositories = 'secret_scanning_enabled_for_new_repositories'; SecretScanningPushProtectionEnabledForNewRepositories = 'secret_scanning_push_protection_enabled_for_new_repositories'; SecretScanningPushProtectionCustomLink = 'secret_scanning_push_protection_custom_link'; DeployKeysEnabledForRepositories = 'deploy_keys_enabled_for_repositories' }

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
            Method      = 'PATCH'
            Path        = '/orgs/{org}'
            OperationId = 'orgs/update'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
