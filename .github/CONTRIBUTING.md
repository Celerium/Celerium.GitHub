# How to contribute to this module

## **Did you find a bug?**

* **Ensure the bug was not already reported** by searching on GitHub under [Issues](https://github.com/Celerium/Celerium.GitHub/issues).

* If you're unable to find an open issue addressing the problem, [open a new one](https://github.com/Celerium/Celerium.GitHub/issues/new). Be sure to include a **title and clear description**, as much relevant information as possible, and a **code sample** or an **executable test case** demonstrating the expected behavior that is not occurring.

## **Did you write a patch that fixes a bug?**

* Open a new GitHub pull request (PR) with the patch.

* Ensure the PR description clearly describes the problem and solution. Include the relevant issue number if applicable.

## **Do you intend to add a new feature or change an existing one?**

* Suggest your change by creating a GitHub issue tagged with "Enhancement"

* Create a branch and start working on your new feature, following feedback from the community.

* Once the new feature is ready, submit a pull request. If the feature is accepted and has passed all CI testing, the pull request will be approved.

## **Working on the code**

* Every endpoint function under `Celerium.GitHub/Public/<Category>` is **generated** from the GitHub OpenAPI spec by `build/New-PublicFunctions.ps1`. Do not edit those files by hand, change the generator (`build/New-PublicFunctions.ps1`, `build/Helpers`) or the spec and regenerate. CI fails when the generated code is out of date.
* Hand written code lives in `Celerium.GitHub/Public/Core` and `Celerium.GitHub/Private`.
* Run `./build/Install-Prerequisites.ps1`, then `./build/Invoke-PesterTests.ps1` and `./build/Test-NamingConvention.ps1` before opening a pull request. See the [contributing guide](https://celerium.github.io/Celerium.GitHub/Contributing.html) for the details.
* Variables and parameters use PascalCase, functions use approved verbs, and commands are called by their full names (no aliases).

Thanks! :heart:

---

> Based off of the Ruby on Rails project [contribution guide](https://github.com/rails/rails/blob/master/CONTRIBUTING.md).
