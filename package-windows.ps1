$ErrorActionPreference = 'Stop'

$projectRoot = $PSScriptRoot
$jdkHome = $env:JAVA_HOME

if ([string]::IsNullOrWhiteSpace($jdkHome)) {
    $javaCommand = Get-Command java -ErrorAction Stop
    $previousErrorActionPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $javaSettings = & $javaCommand.Source -XshowSettings:properties -version 2>&1
        $javaExitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }

    if ($javaExitCode -ne 0) {
        throw "Could not read the active Java installation (exit code $javaExitCode). Set JAVA_HOME to a JDK 17+ installation."
    }

    $javaHomeSetting = $javaSettings |
        Where-Object { "$_" -match '^\s*java\.home\s*=' } |
        Select-Object -First 1

    if ($null -eq $javaHomeSetting) {
        throw 'Could not determine JAVA_HOME. Set JAVA_HOME to a JDK 17+ installation.'
    }

    $jdkHome = ([regex]::Match("$javaHomeSetting", 'java\.home\s*=\s*(.+)$')).Groups[1].Value.Trim()
}

$jdkBin = Join-Path $jdkHome 'bin'
$javac = Join-Path $jdkBin 'javac.exe'
$jar = Join-Path $jdkBin 'jar.exe'
$jpackage = Join-Path $jdkBin 'jpackage.exe'

foreach ($tool in @($javac, $jar, $jpackage)) {
    if (-not (Test-Path -LiteralPath $tool -PathType Leaf)) {
        throw "Required JDK tool not found: $tool. Install a full JDK 17+ and set JAVA_HOME."
    }
}

$buildRoot = Join-Path $projectRoot 'build\jpackage'
$classesDir = Join-Path $buildRoot 'classes'
$inputDir = Join-Path $buildRoot 'input'
$packageDir = Join-Path $buildRoot 'package'
$distDir = Join-Path $projectRoot 'dist'
$appImagePath = Join-Path $packageDir 'HollowBound'
$zipPath = Join-Path $buildRoot 'HollowBound-windows-x64.zip'
$jarPath = Join-Path $inputDir 'HollowBound.jar'

if (Test-Path -LiteralPath $buildRoot) {
    Remove-Item -LiteralPath $buildRoot -Recurse -Force
}

New-Item -ItemType Directory -Path $classesDir, $inputDir, $packageDir -Force | Out-Null

$sourceFiles = @(
    Get-ChildItem -Path (Join-Path $projectRoot 'src') -Filter '*.java' -File -Recurse |
        ForEach-Object { $_.FullName }
)

if ($sourceFiles.Count -eq 0) {
    throw 'No Java source files found under src.'
}

& $javac -encoding UTF-8 -d $classesDir @sourceFiles
if ($LASTEXITCODE -ne 0) {
    throw "javac failed with exit code $LASTEXITCODE."
}

$resourceDir = Join-Path $projectRoot 'res'
if (-not (Test-Path -LiteralPath $resourceDir -PathType Container)) {
    throw 'The res directory was not found.'
}

& $jar --create --file $jarPath --main-class main.Game -C $classesDir . -C $resourceDir .
if ($LASTEXITCODE -ne 0) {
    throw "jar failed with exit code $LASTEXITCODE."
}

& $jpackage `
    --type app-image `
    --name HollowBound `
    --input $inputDir `
    --main-jar HollowBound.jar `
    --main-class main.Game `
    --app-version 1.0.0 `
    --vendor HollowBound `
    --dest $packageDir
if ($LASTEXITCODE -ne 0) {
    throw "jpackage failed with exit code $LASTEXITCODE."
}

if (-not (Test-Path -LiteralPath (Join-Path $appImagePath 'HollowBound.exe') -PathType Leaf)) {
    throw "jpackage completed but the expected launcher was not created at $appImagePath."
}

Compress-Archive -Path $appImagePath -DestinationPath $zipPath -CompressionLevel Optimal -Force
if (-not (Test-Path -LiteralPath $distDir)) {
    New-Item -ItemType Directory -Path $distDir | Out-Null
}

$releaseAppImage = Join-Path $distDir 'HollowBound'
$releaseZip = Join-Path $distDir 'HollowBound-windows-x64.zip'
if (Test-Path -LiteralPath $releaseAppImage) {
    Remove-Item -LiteralPath $releaseAppImage -Recurse -Force
}
if (Test-Path -LiteralPath $releaseZip) {
    Remove-Item -LiteralPath $releaseZip -Force
}
Move-Item -LiteralPath $appImagePath -Destination $releaseAppImage
Move-Item -LiteralPath $zipPath -Destination $releaseZip
Remove-Item -LiteralPath $buildRoot -Recurse -Force

Write-Host "Windows app image: $releaseAppImage"
Write-Host "Distributable ZIP: $releaseZip"
