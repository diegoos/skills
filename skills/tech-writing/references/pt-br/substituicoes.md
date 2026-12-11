# Substituições para português do Brasil

Substituições para palavras e expressões que deixam o texto técnico longo ou pouco claro. A substituição deve manter o sentido da frase. Se uma substituição palavra por palavra mudar o sentido, mude a estrutura da frase. Esta lista é uma orientação da skill. Esta lista não é um vocabulário oficial.

## Conteúdo

- [Expressões prolixas](#expressões-prolixas)
- [Verbo genérico com substantivo](#verbo-genérico-com-substantivo)
- [Verbos de modo e hesitação](#verbos-de-modo-e-hesitação)
- [Estrangeirismos desnecessários](#estrangeirismos-desnecessários)
- [Armadilhas de sentido](#armadilhas-de-sentido)
- [Vícios de IA](#vícios-de-ia)

## Expressões prolixas

| Não recomendado | Use |
| --- | --- |
| a fim de, com o intuito de, com o objetivo de, de modo a, de forma a | para |
| a nível de, em nível de | em, no, na |
| ao invés de (com sentido de "em lugar de") | em vez de |
| aludido, referido, supracitado | este, esse, ou o nome do item |
| antes de mais nada, primeiramente | primeiro |
| caso, no caso de | se |
| com relação a, no que diz respeito a | sobre, para |
| devido a, em virtude de, em razão de | por causa de |
| em seguida, posteriormente | depois |
| previamente | antes |
| fazer uso de, utilizar | usar |
| possuir | ter |
| exibir, visualizar | mostrar, ver |
| requerer, necessitar | precisar de |
| ser capaz de | poder |
| simultaneamente | ao mesmo tempo |
| no momento em que, tão logo | quando |
| ocasionar, acarretar | causar |
| outrossim, ademais | também |
| mediante | com, por meio de |
| uma série de, diversos, vários | o número quando a fonte dá o número, ou "mais de um" |
| levar em consideração, levar em conta | considerar |
| dar uma olhada | examinar |
| simplesmente, facilmente, rapidamente, basta, por favor (em procedimento) | remova |
| e/ou, arquivo(s), etc., ex., i.e. | ou, plural direto, nomeie os itens ou remova, por exemplo, isto é |

## Verbo genérico com substantivo

| Não recomendado | Use |
| --- | --- |
| efetuar a remoção | remover |
| realizar a instalação | instalar |
| proceder à verificação | verificar |
| fazer a validação | validar |
| promover a atualização | atualizar |
| fornecer uma indicação de | mostrar |
| colocar em funcionamento | ligar, iniciar |

Você pode usar "realizar" com o sentido de "tornar real" em uma descrição. Em um procedimento, use o verbo da ação.

## Verbos de modo e hesitação

| Não recomendado | Use |
| --- | --- |
| deveria, poderia, seria | deve, pode, é |
| tem que, tem de | deve |
| deve-se, pode-se (+ infinitivo) | o imperativo |
| recomenda-se, convém, é recomendável | o imperativo |
| talvez, possivelmente, provavelmente | o fato ou a condição |
| pode potencialmente | pode |

## Estrangeirismos desnecessários

Mantenha o termo estrangeiro quando ele é o nome oficial de um produto, de um comando ou de um botão.

| Não recomendado | Use |
| --- | --- |
| deletar | excluir, apagar |
| setar | configurar, definir |
| resetar | redefinir, restaurar |
| startar, estartar | iniciar |
| dar um restart | reiniciar |
| debugar | depurar |
| buildar | compilar, fazer o build |
| comitar | fazer commit |
| deployar, subir para produção | implantar, fazer o deploy |
| linkar | vincular |
| logar, deslogar | entrar, sair |
| printar | capturar a tela, imprimir no log |
| upar | enviar |
| updatar | atualizar |
| customizar | personalizar |
| checar | verificar |
| performance | desempenho |

## Armadilhas de sentido

Estas palavras têm um sentido técnico diferente do sentido comum, ou parecem sinônimos e mudam o fato.

| Palavra | Sentido correto | Erro comum |
| --- | --- | --- |
| verificar | examinar para saber se está correto | "verificou-se uma falha" (escreva "ocorreu uma falha") |
| eventualmente | às vezes | usar com o sentido de "no fim" (escreva "no fim" ou "depois") |
| através de | de um lado para o outro | "através do sistema" (escreva "por meio do sistema" ou "com o sistema") |
| ficar | permanecer em um estado | localização ("o arquivo fica em `/etc`" → "o arquivo está em `/etc`") |
| colocar | pôr em uma posição | dizer uma opinião ("colocou que o erro..." → "informou que o erro...") |
| passar | mover através de ou além de | aplicar ("passar a configuração" → "aplicar a configuração") |
| seguir | vir depois de | obedecer ("seguir as regras" → "obedecer às regras") |
| tirar | remover de um local | obter ou capturar ("tirar um print" → "capturar a tela") |
| executar | fazer um programa ou comando funcionar | fazer um procedimento ("executar o procedimento" → "fazer o procedimento") |
| perder (dados) | os dados deixam de existir | trocar por "diminuir" |
| falhar | parar sem intenção | trocar por "parar" |
| monitorar | examinar de forma contínua | trocar por "encontrar" |
| migrar, converter | uma operação específica | trocar por "mudar" |
| permitir | dar a capacidade | trocar por "ajudar" |
| se (dúvida) | "não mostra se o app funciona" | trocar por "que", que afirma o fato |

## Vícios de IA

Palavras, pontuações e expressões em português para os padrões de [Human pass](../general.md#human-pass). Remova cada ocorrência na varredura final e escreva o fato diretamente.

| Vício | Ação |
| --- | --- |
| travessão (`—`), meia-risca (`–`) ou ` -- ` na prosa | Substitua por ponto final, vírgula, dois-pontos ou parênteses. Mantenha hífens e traços apenas em código, comandos, caminhos e URLs. |
| prontidão (calque de "readiness" fora de contexto militar ou de plantão) | Nomeie o estado ou comportamento real (disponibilidade, carregamento, renderização, saúde do serviço, ou "estar pronto"). |
| endereçar (calque de "address"), alavancar (calque de "leverage"), fomentar, potencializar | resolver, tratar, corrigir; usar, aproveitar; estimular, aumentar (com fato). |
| ..., garantindo que / ..., assegurando que / ..., permitindo que / ..., visando / ..., evitando assim (caudas de gerúndio) | Corte a cauda vazia ou escreva uma segunda frase direta com verbo conjugado. |
| Certamente!, Com certeza!, Ótima pergunta!, Olá! | Remova. Comece com a resposta. |
| Espero ter ajudado, Fique à vontade para perguntar, Estou à disposição | Remova. |
| Vale destacar que, Vale ressaltar que, É importante notar que, Cabe ressaltar que | Remova a locução. Mantenha o fato. |
| Vamos mergulhar, Vamos explorar, Aqui está o que você precisa saber | Remova. Comece com o primeiro fato. |
| Não é apenas X, é Y; Não se trata de X, mas de Y | Escreva Y. |
| Em suma, Em resumo, Em síntese, Em conclusão (no fim do texto) | Remova. Termine no último fato ou passo. |
| crucial, fundamental, robusto, robustez, resiliência (sem critério técnico), sinergia, holístico, de forma holística, jornada, cenário (abstrato), espinha dorsal, pilar | Use a palavra simples ou o fato que pode ser medido. |
| otimizar, viabilizar, aprimorar, abrangente, ecossistema (abstrato), solução (vago), sem fricção, em escala (sem número), de forma eficiente, de ponta a ponta / fim a fim (vago) | Aplique o teste da afirmação vazia: corte, ou diga o escopo ou efeito mensurável. |
| mitigar (fora de gestão formal de risco), contemplar / abrange (vago), alinhado com / em linha com | reduzir ou evitar; incluir ou cobrir; segue ou compatível com. |
| orquestrar (fora de arquitetura como Kubernetes ou Airflow) | organizar, coordenar, controlar |
| em conformidade com (em código simples, fora de norma legal ou compliance) | obedecer a, seguir |
| Abaixo estão os passos, Confira o exemplo a seguir, Este comando executa (quando óbvio) | Remova a ponte vazia ou a narração óbvia. |
| atua como, funciona como, conta com (com sentido de "é" ou "tem") | é, tem |
| A verdadeira questão é, no fundo, o que realmente importa, X vira uma armadilha | Substitua pela afirmação concreta. |
| Não se trata de..., Para deixar claro, Uma abordagem tentadora seria, Você pode pensar que..., mas | Corte o espantalho. Escreva o ponto real. |
| associado a, ligado a, relacionado a (escondendo o mecanismo) | Nomeie a relação exata. |
| especialistas recomendam, boas práticas do mercado (sem fonte) | Cite a fonte ou dê o motivo técnico. |
| com base nas informações disponíveis, não amplamente documentado, provavelmente usa | Diga o que a fonte não informa, ou corte a frase. |
| emojis em texto técnico | Remova. |
