# Hardenia — O Último Guerreiro

Roguelike de ação 2D, hardcore e justo, feito no GameMaker como atividade da
disciplina de Jogos Digitais da UFG. **Versão 1.0**, entregue em 25/11/2026.

**Jogar:** https://hardenia.177-136-207-112.sslip.io (no navegador, sem instalar; o
zip de Windows está no mesmo site). Funciona com teclado e mouse, controle de
videogame e toque.

## Premissa

Hardenia está em guerra há anos. Todos os guerreiros enviados para derrotar o
responsável pela destruição do reino morreram. O protagonista é o último —
considerado o mais fraco de todos. Sem poderes, sem armadura lendária, sem
armas mágicas, sem habilidades especiais. Só uma coisa: persistência.

Cada morte é uma tentativa de descobrir como vencer. A narrativa acompanha a
transformação de "o guerreiro mais fraco" para "o guerreiro que aprendeu".
Dentro da run ele aprende técnicas e pega armas dos Caídos, mas tudo se perde na
morte: quem fica mais forte de uma run para a outra é o jogador.

Mais detalhes em [docs/GDD.md](docs/GDD.md).

O desenvolvimento de combate no Pátio, cartas detalhadas e árvore de técnicas
está descrito em [docs/PATIO_E_LEGADO.md](docs/PATIO_E_LEGADO.md), com regras,
verificações realizadas e testes de engine ainda pendentes.
O [curandeiro do Pátio](docs/CURANDEIRO.md) acrescenta suporte inimigo com cura
interrompível, sem ultrapassar a vida máxima dos aliados.

## Engine

GameMaker **LTS 2026** (versão gratuita, uso não-comercial, export Windows). O
projeto está salvo na IDE **2026.0.0.16**.

Use essa mesma versão em todos os computadores. Abrir o projeto num GameMaker
mais novo (a versão mensal, sem "LTS") converte os arquivos, e quem estiver na
LTS 2026 pode não conseguir mais abrir nem compilar.

## Como abrir o projeto

1. Instale o **GameMaker LTS 2026** (https://gamemaker.io/en/download), abra a
   IDE uma vez e faça login com sua conta.
2. Clone o repositório. Ele é privado, então entre no Git ou no GitHub Desktop
   com uma conta que tenha acesso:
   `git clone https://github.com/AlexandreMouraa/hardenia.git`
3. No GameMaker, **Open** → `Hardenia/Hardenia.yyp`.
4. Aperte **F5** para rodar.

## Trabalhando em equipe

O GitHub é a cópia oficial do projeto. O passo a passo de uma tarefa (branch,
robô, pull request), o que dá conflito no GameMaker e as regras do código
estão no [CONTRIBUTING.md](CONTRIBUTING.md). **Todo trabalho sai do branch
`homologacao` e volta para ele por PR**; a `main` é a versão do site. Quem usa
IA: peça para ela ler o [AGENTS.md](AGENTS.md) antes de mexer.

- **Antes de mexer:** feche o projeto na IDE e só então faça `git pull`. Com o
  projeto aberto, a IDE pode salvar por cima do que chegou.
- **Ao terminar:** rode o robô (seção abaixo) e, se der `OK`, faça commit,
  `git push` do seu branch e abra o PR para a `homologacao`. Não troque de
  computador deixando mudança sem subir.
- **Duas pessoas ao mesmo tempo:** combinem quem mexe em qual sala ou objeto.
  Criar ou apagar um recurso altera o `Hardenia.yyp`, e esse arquivo entra em
  conflito fácil.

## Controles

| Ação | Tecla |
|---|---|
| Mover | `WASD` ou setas |
| Atacar (3 seguidos: combo) | Clique esquerdo ou `J`. O golpe vira sozinho para o inimigo mais perto |
| Golpe carregado (anda devagar enquanto carrega) | Segurar o ataque e soltar quando o personagem piscar |
| Estocada (golpe mais comprido) | Atacar durante o dash ou logo no fim dele |
| Golpe especial (acerta todos em volta, recarga de 3 s) | Clique direito ou `K` |
| Golpe da Fúria (com a barra de Fúria cheia; cada arma tem o seu) | Segurar o clique direito ou `K` |
| Dash (2 cargas, invencível durante o impulso) | `Espaço` |
| Pausar / continuar | `Esc` |
| Voltar ao menu (na pausa) | `M` |
| Opções (na pausa) | `O` |
| Árvore de técnicas (na pausa ou escolha) | `Tab` ou botão na tela; `Esc` volta |
| Menu | `W` `S` ou mouse, `Enter` ou clique |
| Voltar ao menu (na vitória) | `Enter` |
| Sair do jogo (no menu) | `Esc` |
| Tela cheia / janela | `Alt+Enter` |

**Controle de videogame:** alavanca ou direcional para andar, `RB`, `RT` ou `X` para atacar (segurar carrega), `A`, `LB` ou `LT` para o dash, `B` para o giro (segurar: Giro Furioso), `Start` para pausar. Nas telas, `A` confirma e `B` volta. O código fica em `scripts/scr_entrada`.

**Antes da primeira partida** o jogo mostra os controles, e quem joga de mouse é avisado de que o cursor não mira: o golpe vai sozinho no inimigo mais perto.

**Tablet e celular:** os controles aparecem no primeiro toque. O polegar na metade esquerda da tela vira o direcional, e os botões ficam à direita: atacar (segurar carrega), dash, giro e pausa. O golpe vira sozinho para o inimigo mais perto. Mexer o mouse ou usar o teclado esconde tudo de novo.

## Teste de horda

No menu, `H` ou um toque no texto do canto abre um protótipo fora da run: três
ondas de inimigos fracos chegando de fora da tela. Encostar machuca, sem aviso.
Ali, `L` ou um toque no botão de baixo mede quantos inimigos o aparelho aguenta a
60 fps e mostra o número na tela, sem precisar de teclado.

## Como a run funciona

- Cinco salas em sequência: **Ruínas** (esqueletos) → **Catacumbas** (túnel com
  esqueletos, ghouls, wights, arqueiros e conjuradores) → **Pátio** (ghouls, arqueiros,
  defensores e curandeiros) → **Cemitério** (wights) → **O Trono** (chefe). A câmera
  segue o jogador; o HUD mostra a tentativa, as cargas de dash, a fase e quantos
  inimigos faltam.
- **Ondas** (`scripts/scr_variacao`): os inimigos de cada sala chegam em ondas,
  duas nas Ruínas e três nas Catacumbas, no Pátio e no Cemitério, com um respiro
  entre elas e `ONDA N/M` no HUD. A run vencedora, que levava de 2,6 a 6 minutos,
  passou para uns 7 a 15.
- O portão só abre quando a sala está limpa. O portão que leva adiante acende,
  e uma seta amarela na borda da tela aponta para ele quando está fora de vista.
- A barra mostra a **vida**: 5 golpes até morrer. Ela passa de uma sala para a
  outra. Volta 1 ao limpar uma fase pela primeira vez na run, ao vencer o Caído e
  ao limpar uma sala sem levar golpe.
- Ao morrer, a run recomeça na primeira fase, com a vida cheia, e o contador de
  **tentativas** sobe. Uma caveira fica no chão onde o guerreiro caiu.
- **Duelos** (`scripts/scr_duelos`, `obj_enemy_caido`): em cada mapa antes do Trono
  (Ruínas, Catacumbas, Pátio e Cemitério), quando a sala fica limpa, um dos 4 Caídos
  aparece, em ordem sorteada por run, sem repetir. O das Ruínas é o mais fácil.
  Cada um tem arte, rodízio de ataques e falas próprios, e o baú que vem depois
  oferece primeiro as técnicas dele.
- **Armas dos Caídos** (`scripts/scr_armas`, `obj_arma_chao`, `obj_arma_escolha`): o
  Caído vencido larga a arma ao lado de onde caiu. Chegando perto, o jogador escolhe
  ficar com a da mão ou trocar; a que sai fica no chão. Cada arma tem o próprio golpe
  forte (o último do combo e o carregado) e a própria Fúria. **Espada:** o golpe de
  sempre; Fúria: Giro Furioso, 3 de dano em volta. **Machado do Carrasco:** lento,
  largo, todo golpe quebra escudo; o forte é um impacto no chão, em área; Fúria:
  Terremoto, 4 de dano e empurrão enorme em volta. **Adagas do Batedor:** rápidas e
  curtas, combo de 4; o forte são dois cortes com avanço; Fúria: Tempestade, três cortes
  em volta e o dash recarregado. **Alabarda da Sentinela:** alcance longo, golpe
  estreito; o forte atravessa a fila; Fúria: Investida, avanço de 240 px que fere quem
  estiver no caminho. A arma se perde na morte. O Sapador não deixa arma.
- **O Rei Morto** (`obj_enemy_chefe`): 3 fases, uma a cada terço da vida, com
  rodízio próprio.
- **Variação** (`scripts/scr_variacao`): cada sala tem 3 arranjos de inimigos,
  sorteados por run. O **desafio do dia** usa uma semente que sai da data: mesmos
  arranjos, Caídos e cartas para todo mundo, com ranking próprio.
- Todo inimigo avisa antes de atacar: pisca, mostra `!` e desenha no chão a
  zona onde o golpe vai cair. Saia da zona ou atravesse com o dash.
- Cada tipo age de um jeito, e esqueleto, ghoul e wight alternam dois golpes.
  **Esqueleto:** golpe curto. **Ghoul:** rápido e frágil, dá um bote em linha e
  fica exposto no fim. **Wight:** lento e duro, varre um arco largo com aviso
  longo. **Arqueiro:** atira de longe e mostra a linha da flecha antes do tiro.
  **Conjurador:** marca um círculo onde o jogador está e uma bomba cai nele.
  **Defensor** e **curandeiro:** ver [docs/PATIO_E_LEGADO.md](docs/PATIO_E_LEGADO.md).
  Depois do golpe o inimigo fica apagado: é a hora de bater nele.
- Os inimigos agem em grupo: a parede bloqueia a visão, quem perde o jogador vai
  até o último lugar onde o viu, quem vê ou apanha chama os vizinhos, cada um
  chega por um lado e só 2 atacam ao mesmo tempo. Os outros rondam perto.
- Vencer o Trono mostra a tela de vitória, o total de tentativas e o tempo. O jogo
  pede um nome e manda o resultado para o ranking do site.
- **Ciclos** (`ciclo_endurecer`, em `scripts/scr_mapa`): depois do Trono, dá para
  **seguir para o Ciclo 2** (até o 3) em vez de voltar ao menu. As mesmas fases, com
  inimigos mais fortes e mais rápidos, outro arranjo em cada sala e os Caídos de volta.
  Técnicas, arma e Fúria ficam; a vida, as curas e os baús voltam. Morrer no Ciclo 2
  ou 3 encerra a jornada. Cada ciclo vencido vai ao
  ranking, com o nome já preenchido, e o ciclo mais alto vem antes (`RANKING_SQL`, na API).
  Recorde local e estatísticas contam só o Ciclo 1.

## História, clima, som e opções

- **História** (`scripts/scr_historia`, `obj_abertura`, `obj_final`): abertura na
  primeira vez que o jogo abre, frases a cada tantas mortes e um final que muda
  com as tentativas. Falas dos Caídos e do rei: em `scripts/scr_tecnicas`. O texto
  fica junto, para o grupo mexer sem precisar entender o resto.
- **Clima** (`scripts/scr_ambiente`, `obj_ambiente`): escuridão com luz, sombras,
  cinza, neve, fagulhas e vinheta. A escuridão cobre só o chão: inimigos e zonas de
  golpe ficam por cima dela, sempre claros.
- **Som** (`scripts/scr_som`): `musica()` troca a música suave, `som_fundo()` faz o
  mesmo com o som de fundo, `sfx()` toca efeito com o volume das opções.
- **Voz dos inimigos** (`scripts/scr_vozes`): cada tipo tem um som ao notar o
  jogador, um antes do golpe e uma morte. A tabela `global.vozes` diz o arquivo, o
  tom e o volume de cada um: tipo novo ganha voz numa linha. Os arquivos saem de
  `tools/gerar_sons_vozes.py`.
- **Fontes** (`scripts/scr_fonte`): `texto()` e `titulo()`, com acento, iguais no
  Windows e no navegador.
- **Dicas** (`scripts/scr_dicas`): ensinam cada golpe na hora em que serve.
- **Salvo** (`scripts/scr_salvo`): opções, recordes, dicas vistas e marcas de morte
  ficam no aparelho. O personagem nunca: morrer continua zerando a run. O robô não
  lê nem grava esse arquivo.

## Ranking, mapa de mortes e efeitos

- **Rede** (`scripts/scr_rede`): o jogo avisa o site quando uma partida começa,
  quando o jogador morre (sala e posição) e quando uma sala é limpa. Na vitória
  envia nome, tentativas e tempo, e mostra a posição e o top 5. No navegador a
  API fica no mesmo site (`/api/...`); o build de Windows usa o endereço público.
  Sem internet o jogo funciona igual, só a tela de vitória avisa que não
  conectou. O único dado pessoal possível é o nome que o jogador escolhe
  digitar; o IP não é gravado.
- **Tempo da run:** contado em frames na velocidade do jogo (60), sem a pausa,
  então é o mesmo em PC rápido ou lento.
- **Game feel** (`scripts/scr_efeitos`, `obj_fx`): arco de corte no ataque,
  faíscas, micro-pausa de alguns frames e tremor de câmera ao acertar e ao
  morrer. A micro-pausa congela jogador, inimigos e golpes juntos, então não
  muda a justiça do combate.
- **Dash** (`obj_player`): arranca forte e freia suave (tabela `dash_perfil`,
  mesmos 78 px e 10 frames de invencibilidade de antes), direção travada,
  aperto guardado por 8 frames (vale apertar no fim do dash anterior ou na
  micro-pausa) e rastro brilhante, linhas de velocidade, poeira e anel na
  arrancada. O movimento encosta nas paredes e escorrega em quinas de até 6 px
  (`mover_eixo`).
- **Combo** (`obj_player`, `golpear`): três ataques seguidos. O 2º golpe varre
  ao contrário; o 3º é mais largo, vale 2, empurra o inimigo deslizando
  (`obj_enemy`, `empurrao_x/y`) e tem recarga maior (36 frames). Os dois
  primeiros mantêm a recarga do ataque antigo (20 frames), então um inimigo
  comum morre no mesmo tempo de antes. Apertar J na recarga fica guardado.
- **Mira automática** (`obj_player`, `golpear` e `mira_alvo`): clique, `J` e toque
  fazem o mesmo golpe, que vira para o inimigo mais perto até 140 px, sem parede
  no meio, com preferência para quem está para onde o jogador anda. Sem ninguém
  perto, vai para onde ele está virado. Alvo na beira do alcance ganha um passo
  curto até ele. O cursor do sistema some durante o jogo. O robô tem `-mouse` para
  testar o caminho do clique.
- **Técnicas dos Caídos** (`scripts/scr_tecnicas`, `obj_bau`, `obj_tecnicas`): uma
  escolha entre 3 ao começar a run e outra em cada sala limpa, no baú que o último inimigo
  deixa. O portão espera o baú. Valem até a próxima morte, e nada passa para a run
  seguinte. O sorteio usa gerador próprio, para não mexer na sequência aleatória de que o
  robô depende. Técnica nova: acrescentar em `global.tecnicas_lista` e tratar o efeito.
- **Caminho entre as fases** (`scripts/scr_mapa`, `obj_mapa`): ao entrar numa fase
  nova, o guerreiro anda até ela numa estrada em curva, com um medalhão por fase, a
  coroa do Trono e o Caído que apareceu em cada uma (2,5 s, Enter ou clique pula); a
  pausa mostra onde você está. As fases ficam em `global.mapa_fases` (fase nova:
  acrescentar lá).
- **Câmera:** agora em código (`obj_player`, End Step), centrada e presa nas
  bordas, seguindo com um leve atraso, mais o tremor.

## Teste automático (robô)

O jogo tem um robô que joga a run inteira sozinho — anda desviando das paredes,
foge das zonas de golpe, ataca e usa o dash — e registra tudo. Serve para
conferir, antes de subir uma mudança, que o jogo continua terminável do menu à
vitória e sem erro. No Windows, na pasta do repositório:

```
powershell -ExecutionPolicy Bypass -File tools\autotest.ps1
```

Ele compila com o GameMaker instalado (precisa ter feito login na IDE uma vez),
roda 3 runs em velocidade acelerada, sem som e em janela, e termina com `OK` ou
`PROBLEMAS ENCONTRADOS`. Log e prints ficam em `%LOCALAPPDATA%\Hardenia\autotest\`.

| Opção (`-Extra "..."`) | O que faz |
|---|---|
| `-morrer` | morre uma vez em cada sala na 1ª run (testa morte, volta ao começo da run e a vida) |
| `-mouse` | ataca com o clique em vez do `J` (testa o caminho do clique; o golpe é o mesmo) |
| `-tecnicas` | começa a run com todas as técnicas e reprova se alguma não fizer efeito (soma `tecnicas=N` no resumo) |
| `-semarmas` | não pega as armas dos Caídos e fica só com a espada: o resumo tem de ser igual ao de antes das armas (sem a opção, o robô troca de arma e soma `armas=N`, quantas golpearam) |
| `-arma X` | joga a run inteira com a arma `X` na mão (`espada`, `machado`, `adagas` ou `alabarda`), sem trocar: serve para comparar as armas (soma `arma=X` no resumo; o tempo de cada sala sai no log, em `sala_limpa`) |
| `-carregar` | segura o ataque depois de cada golpe e solta com a carga cheia (testa o golpe carregado; soma `carregados=N` no resumo) |
| `-especial` | usa o golpe especial sempre que tem alvo perto e recarga pronta (soma `especiais=N` no resumo e registra os acertos de cada giro) |
| `-estocar` | com alvo perto e carga de dash, dá o dash e ataca logo depois (soma `estocadas=N` no resumo). Vida sempre cheia: testa o fluxo, não o balanceamento |
| `-formas` | confere a geometria das zonas de golpe e dá uma das 4 formas a cada inimigo, com mais vida (print de cada forma; `formas=8` no resumo quando todas apareceram). Vida sempre cheia, como no `-estocar` |
| `-grupo` | na primeira sala, fica parado e confere visão, memória, alerta dos vizinhos e cerco (print `cerco`; `grupo=1` no resumo) |
| `-horda` | joga as 3 ondas da sala de teste e depois mede o limite do aparelho a 60 fps (rodar com `-Runs 1`) |
| `-desatento 40` | ignora 40% dos avisos, como um jogador distraído |
| `-diag` | registra as decisões do robô a cada segundo |
| `-ciclos` | depois do Trono segue para o Ciclo 2 e joga até vencê-lo (soma `ciclos=N` no resumo; 2 runs cabem no limite de 40 min do jogo: `-Runs 2`) |
| `-toque` | joga pelos controles de toque, com dedos de mentira, e reprova se o direcional não andar para onde o robô mandou (soma `toque=1` no resumo) |
| `-desafio` | joga o desafio do dia; com `-api`, testa o ranking dele |
| `-api URL` | liga a rede e manda os eventos para essa API (teste local; sem isso o robô não envia nada) |
| `-nome X` | com `-api`, digita X na vitória e envia ao ranking |

Na primeira run o robô também confere o level design de cada sala: inimigo
nascendo dentro de parede, inimigo ou portão sem caminho até o jogador. Ele abre
as telas do menu, passa pela abertura e pelo final, reprova se faltar música na
sala, se algum dos 4 Caídos não aparecer em 3 runs ou se as 3 fases do rei não
aparecerem, e confere cada arranjo de inimigos.

O robô só existe quando o jogo abre com `-autotest` (`obj_autotest`); jogando
normal, nada dele roda. Ele controla o jogador pelas mesmas variáveis que o
teclado preenche (`obj_player`, Step) e dispara os eventos reais de ataque e pausa.

## Como gerar a versão para entregar

**Windows (.zip):** no topo da IDE escolha a plataforma **Windows**, clique em
**Create Executable** (ícone de caixa) e escolha **Package as Zip**. Quem
recebe só descompacta e abre o `Hardenia.exe`.

**Pela linha de comando** (sem abrir a IDE, precisa do login feito uma vez):

```
powershell -ExecutionPolicy Bypass -File tools\build-windows.ps1   # zip de Windows
powershell -ExecutionPolicy Bypass -File tools\build-web.ps1       # versão HTML5
```

**Navegador (link):** a versão HTML5 (`tools\build-web.ps1`, ou plataforma
**HTML5** na IDE) gera uma pasta estática que roda em qualquer servidor. É a
que está publicada no site do jogo. Na IDE, o módulo HTML5 é baixado pelo
Target Manager na primeira vez.

## Site e servidor

O site do jogo fica em `deploy/`: página inicial com ranking ao vivo, mapa de
mortes (`site/mapa/`), novidades de cada versão (`site/novidades/`) e a API que
guarda ranking, eventos e opiniões (`api/hardenia_api.py`, Python sem
dependências, banco SQLite). O `deploy/deploy.sh` monta o site com os builds e
publica no servidor; só roda com a chave de acesso, que fica com o Alexandre.
