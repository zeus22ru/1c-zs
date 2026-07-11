param(
    [string]$SourcePath = "src",
    [string]$OutputPath = "build/reports/bsl"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root $SourcePath
$output = Join-Path $root $OutputPath

if (-not (Test-Path -LiteralPath $source)) {
    throw "Каталог исходников не найден: $source"
}

New-Item -ItemType Directory -Force -Path $output | Out-Null

if ($env:BSL_LS_JAR) {
    if (-not (Test-Path -LiteralPath $env:BSL_LS_JAR)) {
        throw "BSL_LS_JAR указывает на отсутствующий файл: $env:BSL_LS_JAR"
    }
    & java -jar $env:BSL_LS_JAR --configuration (Join-Path $root ".bsl-language-server.json") --analyze --srcDir $source --outputDir $output --reporter json --reporter junit
    exit $LASTEXITCODE
}

if (Get-Command docker -ErrorAction SilentlyContinue) {
    $sourceFull = (Resolve-Path -LiteralPath $source).Path
    $outputFull = (Resolve-Path -LiteralPath $output).Path
    & docker run --rm `
        -v "${sourceFull}:/workspace/src:ro" `
        -v "${outputFull}:/workspace/output" `
        -v "${root}/.bsl-language-server.json:/workspace/.bsl-language-server.json:ro" `
        ghcr.io/1c-syntax/bsl-language-server:0.29.0 `
        --configuration /workspace/.bsl-language-server.json `
        --analyze --srcDir /workspace/src --outputDir /workspace/output `
        --reporter json --reporter junit
    exit $LASTEXITCODE
}

throw "Установите Docker или задайте BSL_LS_JAR. Требования указаны в tools.json."

