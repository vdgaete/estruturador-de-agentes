# Estruturador de Agentes

Uma equipe de agentes pronta para usar em qualquer projeto, com papéis definidos, um ciclo de trabalho e um prédio que mostra quem está em cada sala.

## Ver o prédio

Baixe a pasta e abra `predio/index.html` com dois cliques. Não precisa de internet nem de instalação. Escolha o projeto na lista do alto e clique numa sala para ver o que a pessoa faz, a quem responde e o que pode decidir.

A página mostra a última anotação, com a hora. Ela não acompanha os agentes sozinha: alguém precisa anotar.

## Começar um projeto (Windows)

Abra o PowerShell nesta pasta:

```powershell
powershell -ExecutionPolicy Bypass -File .\novo-projeto.ps1 -Nome "Loja de Bolos"
```

Depois, em `projetos/loja-de-bolos/equipe.js`, apague quem não vai usar e copie a linha de Produção para cada tarefa. Mantenha uma pessoa por linha, com vírgula entre elas, e um `id` diferente para cada uma. Para ter mascote, ponha a imagem na pasta do projeto, escreva `"mascote":"imagem.png",` antes de `"atualizado"` e `"gata":true` na linha de quem fica com ela.

## Anotar uma mudança

```powershell
powershell -ExecutionPolicy Bypass -File .\atualiza.ps1 -Projeto loja-de-bolos -Id visual -Estado entregou -Resultado "Tela inicial pronta."
```

Os estados são `trabalhando`, `entregou`, `esperando` e `descansando`. Use `-Faz` para mudar o texto do que a pessoa faz.

## O que há aqui

- `papeis/`: a missão e os limites de cada papel, com uma instrução pronta para copiar. "Loop e engajamento" e "Toque e som" são só para jogos; os outros servem a qualquer projeto.
- `ciclo.md`: como a equipe testa, critica, decide e melhora, e o que sempre depende da pessoa dona.
- `projetos/`: o modelo e os seus projetos.
