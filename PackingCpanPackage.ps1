# Single source of truth for the release version: the $VERSION in the main module.
function Get-VersionFromModule {
    param (
        [String]
        $File = "lib/AsposeCellsCloud/CellsApi.pm"
    )
    if (-not (Test-Path $File)) {
        throw "Version source not found: $File"
    }
    $match = Select-String -Path $File -Pattern "our\s+\`$VERSION\s*=\s*'([^']+)'" | Select-Object -First 1
    if (-not $match) {
        throw "No 'our `$VERSION' declaration found in $File"
    }
    return $match.Matches[0].Groups[1].Value
}

function Write-TextFile {
    param (
        [String]$Path,
        [String]$Content
    )
    [System.IO.File]::WriteAllText((Resolve-Path $Path), $Content, (New-Object System.Text.UTF8Encoding($false)))
}

# Rewrite every release metadata file in the staged package to the same version,
# so Makefile.PL / Build.PL / META.json / META.yml can never drift apart again.
function Set-PackageVersion {
    param (
        [String]$Root,
        [String]$Version
    )

    $makefile = Join-Path $Root "Makefile.PL"
    $content = (Get-Content $makefile -Raw) -replace "'VERSION'\s*=>\s*'[^']*'", "'VERSION' => '$Version'"
    Write-TextFile $makefile $content

    $build = Join-Path $Root "Build.PL"
    $content = (Get-Content $build -Raw) -replace "dist_version\s*=>\s*'[^']*'", "dist_version => '$Version'"
    Write-TextFile $build $content

    # META.json must be plain JSON: drop the stray leading '---' and sync versions.
    $metaJsonPath = Join-Path $Root "META.json"
    $content = (Get-Content $metaJsonPath -Raw) -replace "^﻿?---\r?\n", ""
    $content = $content -replace '"version"\s*:\s*"\d+\.\d+(?:\.\d+)?"', ('"version" : "' + $Version + '"')
    try {
        $null = $content | ConvertFrom-Json
    } catch {
        throw "META.json is not valid JSON after version sync: $_"
    }
    Write-TextFile $metaJsonPath $content

    # META.yml: the top-level version and the per-package versions under provides,
    # but not the meta-spec version (indented by two spaces).
    $metaYmlPath = Join-Path $Root "META.yml"
    $content = (Get-Content $metaYmlPath -Raw) -replace "(?m)^(version:\s*)'?[\d.]+'?\s*$", ('${1}' + $Version)
    $content = $content -replace "(?m)^(    version:\s*)'?[\d.]+'?\s*$", ('${1}' + $Version)
    Write-TextFile $metaYmlPath $content
}

$APIVersion = Get-VersionFromModule "lib/AsposeCellsCloud/CellsApi.pm"
New-Item  -Path "temp" -ItemType Directory
$packageFolder =  "AsposeCellsCloud-CellsApi-{0}" -f $APIVersion
New-Item  -Path  "temp/$packageFolder/" -ItemType Directory
Copy-Item -Path "docs" -Destination  "temp/$packageFolder/docs" -Recurse
Copy-Item -Path "lib" -Destination  "temp/$packageFolder/lib" -Recurse
Copy-Item -Path "Build.PL" -Destination  "temp/$packageFolder/Build.PL"
Copy-Item -Path "Makefile.PL" -Destination  "temp/$packageFolder/Makefile.PL"
Copy-Item -Path "MANIFEST" -Destination  "temp/$packageFolder/MANIFEST"
Copy-Item -Path "META.json" -Destination  "temp/$packageFolder/META.json"
Copy-Item -Path "META.yml" -Destination  "temp/$packageFolder/META.yml"
Copy-Item -Path "README.md" -Destination  "temp/$packageFolder/README.md"
Set-PackageVersion -Root "temp/$packageFolder" -Version $APIVersion
$null = Set-Location .\temp
tar -czvf "$packageFolder.tar.gz" $packageFolder
Move-Item "$packageFolder.tar.gz" ../packages/
Set-Location ../
Remove-Item  -Path "temp" -Recurse
# Compress-7Zip -ArchiveFileName  "$packageFolder.tar" -Path  "temp"  -Format Tar
# Compress-7Zip -ArchiveFileName  "packages/$packageFolder.tar.gz" -Path  "$packageFolder.tar"  -Format  GZip
# Remove-Item  -Path "temp" -Recurse
# Remove-Item  -Path "$packageFolder.tar"
