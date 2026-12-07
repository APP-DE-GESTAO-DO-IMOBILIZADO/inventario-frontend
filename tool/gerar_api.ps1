# Gera de novo o cliente da API (packages/inventario_api) a partir do OpenAPI do backend.
#
# Uso (na raiz do repositorio):
#   .\tool\gerar_api.ps1                                # usa a copia em api/openapi.json
#   .\tool\gerar_api.ps1 -Url http://localhost:8000     # baixa o openapi.json do backend antes
#
# Precisa de: Node (npx), Java 11+ (usa o do Android Studio se nao houver no PATH) e Flutter.
param(
    [string]$Url = ""
)
$ErrorActionPreference = "Stop"
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz

# Flutter por um caminho sem espaco (C:\Android\flutter e um atalho para a instalacao).
if (-not (Get-Command dart -ErrorAction SilentlyContinue)) {
    foreach ($bin in @("C:\Android\flutter\bin", (Join-Path $env:USERPROFILE "flutter\bin"))) {
        if (Test-Path $bin) { $env:PATH = "$bin;$env:PATH"; break }
    }
}
$jbr = "C:\Program Files\Android\Android Studio\jbr"
if (Test-Path "$jbr\bin\java.exe") {
    $env:JAVA_HOME = $jbr
    $env:PATH = "$jbr\bin;$env:PATH"
}

if ($Url -ne "") {
    Write-Host "Baixando $Url/openapi.json ..."
    Invoke-WebRequest -Uri "$Url/openapi.json" -OutFile "api\openapi.json" -UseBasicParsing
}

$saida = "packages\inventario_api"
if (Test-Path $saida) { Remove-Item -Recurse -Force $saida }

# O FastAPI descreve arquivo enviado como "contentMediaType" (OpenAPI 3.1). O gerador
# so entende "format: binary"; sem isto o campo de arquivo vira texto. A copia em
# api/openapi.json fica igual a do backend; a troca e feita numa copia temporaria.
$u8 = New-Object System.Text.UTF8Encoding $false
$spec = [System.IO.File]::ReadAllText((Resolve-Path "api\openapi.json"))
# FastAPI mais novo ja manda os dois: ai so tira o contentMediaType, senao "format" repete.
$spec = [regex]::Replace($spec, '"format":\s*"binary",\s*"contentMediaType":\s*"application/octet-stream"', '"format": "binary"')
$spec = [regex]::Replace($spec, '"contentMediaType":\s*"application/octet-stream"', '"format": "binary"')
New-Item -ItemType Directory -Force "build" | Out-Null
[System.IO.File]::WriteAllText((Join-Path $raiz "build\openapi.gerador.json"), $spec, $u8)

# A versao do gerador fica fixa em openapitools.json, para o resultado nao mudar sozinho.
npx --yes "@openapitools/openapi-generator-cli@2.15.3" generate -c api/openapi-generator.yaml -i build/openapi.gerador.json
if ($LASTEXITCODE -ne 0) { throw "openapi-generator falhou" }

# O gerador escreve um minimo de Dart antigo (3.5); o json_serializable atual
# gera codigo que pede Dart 3.8 ou mais novo.
$pubspec = Join-Path $saida "pubspec.yaml"
$texto = (Get-Content $pubspec -Raw) -replace "sdk: '>=[0-9.]+ <4\.0\.0'", "sdk: '>=3.8.0 <4.0.0'"
[System.IO.File]::WriteAllText((Resolve-Path $pubspec), $texto)

# Defeito do gerador: quando dois modelos tem a mesma lista de valores fixos
# (ex.: provedores_permitidos em EmpresaNova e EmpresaAlteracao), ele declara a
# mesma classe de enum nos dois arquivos, e o Dart nao compila. Aqui a copia que
# esta "no arquivo errado" ganha o nome do proprio modelo.
# Some se o backend declarar esse enum como um tipo com nome (vira $ref).
$declaracoes = @{}
foreach ($arq in Get-ChildItem (Join-Path $saida "lib\src\model") -Filter *.dart) {
    $conteudo = [System.IO.File]::ReadAllText($arq.FullName)
    $modelo = [regex]::Match($conteudo, 'abstract class (\w+) implements').Groups[1].Value
    foreach ($m in [regex]::Matches($conteudo, 'class (\w+) extends EnumClass')) {
        $nome = $m.Groups[1].Value
        if (-not $declaracoes.ContainsKey($nome)) { $declaracoes[$nome] = @() }
        $declaracoes[$nome] += [pscustomobject]@{ Arquivo = $arq.FullName; Modelo = $modelo }
    }
}
foreach ($nome in $declaracoes.Keys) {
    $lista = $declaracoes[$nome]
    if ($lista.Count -lt 2) { continue }
    $dono = ($lista | Where-Object { $_.Modelo -and $nome.StartsWith($_.Modelo) } | Select-Object -First 1)
    foreach ($d in $lista) {
        if ($dono -and $d.Arquivo -eq $dono.Arquivo) { continue }
        if (-not $dono -or -not $d.Modelo) { throw "Enum repetido sem dono claro: $nome" }
        $novo = $d.Modelo + $nome.Substring($dono.Modelo.Length)
        $minAntigo = $nome.Substring(0, 1).ToLower() + $nome.Substring(1)
        $minNovo = $novo.Substring(0, 1).ToLower() + $novo.Substring(1)
        $c = [System.IO.File]::ReadAllText($d.Arquivo)
        $c = $c.Replace($nome, $novo).Replace($minAntigo, $minNovo)
        [System.IO.File]::WriteAllText($d.Arquivo, $c, $u8)
        Write-Host "Enum repetido: $nome virou $novo em $(Split-Path -Leaf $d.Arquivo)"
    }
}

Push-Location $saida
try {
    dart pub get
    if ($LASTEXITCODE -ne 0) { throw "dart pub get falhou" }
    dart run build_runner build --delete-conflicting-outputs
    if ($LASTEXITCODE -ne 0) { throw "build_runner falhou" }
} finally {
    Pop-Location
}
Write-Host "Cliente gerado em $saida"
