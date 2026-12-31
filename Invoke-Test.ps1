
<#PSScriptInfo

.VERSION 1.0

.GUID eef73233-86d1-4564-8cfd-1495effdad75

.AUTHOR jdfenw@gmail.com

.COMPANYNAME John D. Fisher

.COPYRIGHT 2024 John D. Fisher

.TAGS

.LICENSEURI https://github.com/jfishe/ctags_markdown/blob/main/LICENSE

.PROJECTURI https://github.com/jfishe/ctags_markdown

.ICONURI

.EXTERNALMODULEDEPENDENCIES

.REQUIREDSCRIPTS

.EXTERNALSCRIPTDEPENDENCIES

.RELEASENOTES


.PRIVATEDATA

#>

<#

.DESCRIPTION
 Invoke ctags and compare expected tags file.

#>
[CmdletBinding()]
Param()

$ctags_exe = Get-Command 'ctags'
$readtags_exe = Get-Command 'readtags'

$PathCtags = Get-Item -Path "$PSScriptRoot\ctags.d"
$PathTest = Get-ChildItem -Path "$PSScriptRoot\tests\*.md"

$Parameters = @(
        "--options=NONE",
        "--options=$PathCtags",
        "--sort=yes",
        "--tag-relative=always"
        )

$ReadTags_Parameters = @(
    # readtags v6.1 ignores options that follow the --list action.
    "--extension-fields",
    "--line-number",
    "--list"
    )
$Differences = 0
foreach ($item in $PathTest) {
    $TagsOut = "$($item.Directory)\$($item.BaseName)"
    &$ctags_exe $Parameters -o "$TagsOut.tags" $item 2> "$TagsOut.out"
    $DifferenceObject = @(&$readtags_exe --tag-file "$TagsOut.tags" $ReadTags_Parameters)
    $ReferenceObject = @(&$readtags_exe --tag-file "$TagsOut.expectedtags" $ReadTags_Parameters)
    Write-Verbose "${TagsOut}.tags"
    Write-Verbose "${TagsOut}.expectedtags"
    $Result = Compare-Object -ReferenceObject $ReferenceObject -DifferenceObject $DifferenceObject
    if ($Result) {
        $Differences++
        # Format now; exit discards output that is still being formatted.
        Write-Output "$($item.Name):" ($Result | Format-List | Out-String)
    }
}

if ($Differences) {
    exit 1
}
