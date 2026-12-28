# Cria um projeto novo a partir do modelo e o põe na lista da página.
# Exemplo: .\novo-projeto.ps1 -Nome "Loja de Bolos"
param([Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$Nome)
$ErrorActionPreference = 'Stop'
$utf8 = New-Object Text.UTF8Encoding $false
$projetos = Join-Path $PSScriptRoot 'projetos'

# "Loja de Bolos" vira a pasta "loja-de-bolos"
$semAcento = $Nome.Normalize([Text.NormalizationForm]::FormD) -replace '\p{Mn}', ''
$id = ($semAcento.ToLowerInvariant() -replace '[^a-z0-9]+', '-').Trim('-')
if (-not $id) { throw 'O nome precisa ter letras ou números.' }
$pasta = Join-Path $projetos $id
if (Test-Path $pasta) { throw "Já existe um projeto na pasta '$id'." }

$nomeJson = $Nome | ConvertTo-Json -Compress
$linhas = [IO.File]::ReadAllLines((Join-Path $projetos 'modelo\equipe.js'), $utf8)
$linhas[0] = $linhas[0].Replace('"projeto":"Modelo"', '"projeto":' + $nomeJson)

$lista = Join-Path $projetos 'lista.js'
$itens = @([IO.File]::ReadAllLines($lista, $utf8) | Where-Object { $_ -match '^\{' } | ForEach-Object { $_.TrimEnd().TrimEnd(',') })
$itens += '{"id":"' + $id + '","nome":' + $nomeJson + '}'

[void](New-Item -ItemType Directory $pasta)
[IO.File]::WriteAllLines((Join-Path $pasta 'equipe.js'), $linhas, $utf8)
[IO.File]::WriteAllText($lista, "window.PROJETOS=[`r`n" + ($itens -join ",`r`n") + "`r`n];`r`n", $utf8)

"Projeto criado: projetos\$id"
"Abra predio\index.html e escolha '$Nome' na lista."
