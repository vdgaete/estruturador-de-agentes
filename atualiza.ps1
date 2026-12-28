# Muda a situação de uma pessoa da equipe e a hora da anotação.
# Exemplo: .\atualiza.ps1 -Projeto loja-de-bolos -Id visual -Estado entregou -Resultado "Tela inicial pronta."
# -Resultado "" apaga o resultado. Cada pessoa ocupa uma linha do equipe.js; mantenha assim.
param(
  [Parameter(Mandatory=$true)][ValidatePattern('^[A-Za-z0-9-]+$')][string]$Projeto,
  [Parameter(Mandatory=$true)][string]$Id,
  [Parameter(Mandatory=$true)][ValidateSet('trabalhando','entregou','esperando','descansando')][string]$Estado,
  [string]$Resultado,
  [string]$Faz
)
$ErrorActionPreference = 'Stop'
$arquivo = Join-Path $PSScriptRoot "projetos\$Projeto\equipe.js"
$utf8 = New-Object Text.UTF8Encoding $false
$trava = New-Object Threading.Mutex $false, 'EstruturadorDeAgentes'
try { [void]$trava.WaitOne() } catch [Threading.AbandonedMutexException] { }
try {
  $linhas = [IO.File]::ReadAllLines($arquivo, $utf8)
  $ids = @(); $alvo = -1
  for ($n = 0; $n -lt $linhas.Length; $n++) {
    if ($linhas[$n] -match '^\{"id":"([^"]+)"') { $ids += $Matches[1]; if ($Matches[1] -eq $Id) { $alvo = $n } }
  }
  if ($alvo -lt 0) { throw "Não existe '$Id'. Use um destes: $($ids -join ', ')" }

  $virgula = ''
  if ($linhas[$alvo].TrimEnd().EndsWith(',')) { $virgula = ',' }
  $pessoa = $linhas[$alvo].TrimEnd().TrimEnd(',') | ConvertFrom-Json
  $pessoa.estado = $Estado.ToLowerInvariant()
  if ($PSBoundParameters.ContainsKey('Faz')) { $pessoa.faz = $Faz }
  if ($PSBoundParameters.ContainsKey('Resultado')) { $pessoa | Add-Member -Force NoteProperty resultado $Resultado }
  $linhas[$alvo] = ($pessoa | ConvertTo-Json -Compress -Depth 5) + $virgula

  $hora = (Get-Date).ToString('dd/MM/yyyy, HH:mm', [Globalization.CultureInfo]::InvariantCulture)
  $linhas[0] = $linhas[0] -replace '"atualizado":"[^"]*"', ('"atualizado":"' + $hora + '"')
  [IO.File]::WriteAllLines($arquivo, $linhas, $utf8)
  "$($pessoa.nome): $($pessoa.estado) ($hora)"
} finally { $trava.ReleaseMutex(); $trava.Dispose() }
