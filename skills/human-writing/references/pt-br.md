# Regras para português brasileiro (pt-br)

Referência para [`SKILL.md`](../SKILL.md) e complemento de [`patterns.md`](patterns.md).

## Escrita natural em português

- **Pessoa certa para o meio.** Alinhe `eu`, `nós` ou `você` ao leitor e ao formato (e-mail, mensagem, artigo, ensaio). Evite terceira pessoa impessoal ou burocrática (`o usuário deve`, `verifica-se que`) quando uma pessoa fala diretamente com outra.
- **Verbo direto no lugar de substantivo abstrato.** Prefira o verbo simples ao substantivo derivado com verbo vazio: `implementar` em vez de `realizar a implementação`, `decidir` em vez de `tomar a decisão`, `usar` em vez de `fazer uso de`.
- **Voz ativa e sujeito humano.** Nomeie quem executa a ação ou fale com o leitor. Evite sujeitos inanimados fazendo ações humanas (`a decisão emerge`, `o mercado recompensa`, `o código decide`).
- **Registro e ritmo.** Preserve contrações e tom natural em contextos informais (`pra`, `tá`, frases diretas em chat). Varie o tamanho das frases e ligue ideias com conjunções naturais (`porque`, `mas`, `embora`, `quando`) em vez de empilhar frases curtas isoladas.

## Palavras e calques para revisar

Corte quando usadas como clichê, calque ou preenchimento; mantenha quando forem o termo literal e natural do contexto (por exemplo, `jornada de trabalho`, `cenário de teste`, `ficar pronto` em tom informal).

### Cortar sempre (calques e vícios puros)

| Padrão | Ação |
| --- | --- |
| `prontidão` (fora de contexto militar) | Nomeie o estado real (disponibilidade, carregamento, estar pronto) |
| `endereçar` (calque de "address") | resolver, tratar, corrigir |
| `alavancar`, `fomentar`, `potencializar` (figurativos) | usar, aproveitar, estimular, aumentar (com fato) |
| Travessão (`—`), meia-risca (`–`) ou ` -- ` na prosa | Substitua por ponto final, vírgula, dois-pontos ou parênteses, salvo se `voice` usar. Mantenha em código, comandos, caminhos e URLs. |
| Caudas de gerúndio vazias (`..., garantindo que`, `..., assegurando que`, `..., permitindo que`, `..., visando`, `..., destacando`, `..., refletindo`, `..., reforçando`, `..., evitando assim`) | Corte a cauda vazia ou escreva uma frase direta com verbo conjugado. |
| Aberturas e pontes vazias (`Vale destacar que`, `Vale ressaltar que`, `É importante notar que`, `Cabe ressaltar que`, `Vamos mergulhar`, `Vamos explorar`, `Aqui está o que você precisa saber`) | Corte a introdução e comece pelo primeiro fato. |
| Aforismos e enchimento (`A verdade é que`, `No fundo`, `No fim das contas`, `Quando se trata de`, `No mundo atual`, `Em um cenário cada vez mais...`, `A verdadeira questão é`, `X vira uma armadilha`) | Substitua pela afirmação direta e específica. |
| Contrastes binários e espantalhos (`Não é apenas X, é Y`, `Não se trata de X, mas de Y`, `Para deixar claro`, `Uma abordagem tentadora seria`, `Você pode pensar que..., mas`) | Escreva Y ou o ponto real diretamente. |
| Fechamentos genéricos e metanarração (`Em suma`, `Em resumo`, `Em síntese`, `Em conclusão`, `Abaixo estão os passos`, `Confira o exemplo a seguir`) | Corte e termine no último fato concreto. |
| Resíduos de chatbot (`Certamente!`, `Com certeza!`, `Ótima pergunta!`, `Espero ter ajudado`, `Fique à vontade para perguntar`, `Estou à disposição`) | Remova o invólucro conversacional. |
| Falsas autoridades e lacunas inventadas (`especialistas recomendam`, `boas práticas do mercado`, `com base nas informações disponíveis`, `provavelmente`) | Cite a fonte real ou diga o que a fonte não informa. |

### Avaliar no contexto

| Evitar quando vago ou burocrático | Usar no lugar quando couber |
| --- | --- |
| `mitigar` (fora de gestão formal de risco) | reduzir, evitar |
| `contemplar`, `abrange` (vago) | incluir, cobrir |
| `alinhado com`, `em linha com` | segue, compatível com |
| `sem fricção`, `de ponta a ponta`, `fim a fim` (vago), `em escala` (sem número) | Descreva o fluxo concreto, dê o número ou corte |
| `jornada`, `cenário` (abstrato), `ecossistema` (abstrato) | Nomeie o processo, a situação ou o sistema real |
| `holístico`, `de forma holística`, `sinergia`, `espinha dorsal`, `pilar` | Corte ou nomeie a parte concreta |
| `robusto`, `robustez` (figurativo), `resiliência` (sem critério) | Use o critério mensurável ou corte |
| `crucial`, `fundamental`, `transformador`, `revolucionário`, `abrangente` | Corte ou mostre o efeito com fatos |
| `viabilizar`, `aprimorar`, `otimizar`, `desvendar`, `navegar` (figurativo) | permitir, melhorar, reduzir tempo/custo, explicar, lidar com |
| `mergulhar`, `mergulho profundo`, `orquestrar` (fora de Kubernetes/Airflow) | analisar, examinar; organizar, coordenar |
| `atua como`, `funciona como`, `conta com`, `possui` | `é`, `tem` |
| `através de` (com sentido de meio) | `por meio de`, `com` |
| `eventualmente` (com sentido de "no fim") | `no fim`, `depois` |
| `verificar-se` ("verificou-se uma falha") | `ocorrer` ("ocorreu uma falha") |
| `ficar` (localização permanente) | `estar` |
