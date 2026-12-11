# Regras para português do Brasil

Regras para texto técnico em português do Brasil. Estas regras adaptam o ASD-STE100 Issue 9 (Parte 1) para a gramática do português e para o trabalho com software. A base é o Português Técnico Simplificado (PTS). Este arquivo tem somente as regras próprias do português. As regras comuns estão em [`../general.md`](../general.md). As substituições de palavras estão em [`substituicoes.md`](substituicoes.md).

## Conteúdo

- [Modo estrito](#modo-estrito)
- [Verbos](#verbos)
- [Frases](#frases)
- [Palavras](#palavras)
- [Avisos de segurança](#avisos-de-segurança)
- [Pontuação e contagem de palavras](#pontuação-e-contagem-de-palavras)
- [Lista de verificação](#lista-de-verificação)

## Modo estrito

O ASD-STE100 não tem versão oficial para o português. No modo estrito, diga isso no texto entregue e não declare conformidade formal.

## Verbos

- Use somente estas formas: infinitivo, imperativo, presente do indicativo, pretérito perfeito, futuro do presente simples e particípio como adjetivo ("o pacote instalado").
- Depois de "se" ou "quando", use o futuro do subjuntivo: "Se o build falhar, leia o log."
- Depois de "que" em uma ordem, use o presente do subjuntivo: "Certifique-se de que a porta esteja livre."
- Não use o gerúndio como verbo. Escreva "O servidor processa a requisição", e não "O servidor está processando a requisição". Escreva "Quando você executar o script, o log mostra a porta", e não "Executando o script, o log mostra a porta". Nunca escreva "vamos estar enviando". O gerúndio pode aparecer em um título ou em um nome técnico.
- Não use tempos compostos. Escreva "o job falhou", e não "o job tem falhado" ou "o job havia falhado".
- Não use o pretérito imperfeito nem o futuro do pretérito: "deveria", "poderia", "seria", "teria", "gostaria".
- O português tem duas formas de voz passiva: "ser" + particípio ("As requisições são encaminhadas") e a passiva com "-se" ("Instala-se o pacote"). As duas formas seguem a regra de [Verbs](../general.md#verbs): use uma voz passiva somente em uma descrição, quando o agente é desconhecido. Escreva "Um proxy encaminha as requisições", e não "As requisições são encaminhadas por um proxy". Escreva "Instale o pacote", e não "Instala-se o pacote".
- O "-se" de sujeito indeterminado segue a mesma regra. Escreva "Desligue o serviço", e não "Recomenda-se desligar o serviço".
- Você pode usar "estar" ou "ficar" + particípio para indicar um estado: "O serviço está desativado.", "O botão fica desabilitado." Isso não é voz passiva. Os verbos pronominais por natureza ("certifique-se", "afaste-se") são permitidos.
- Os dois verbos auxiliares de modo são "poder" (possibilidade ou capacidade) e "dever" (obrigação). Não use "dever" para probabilidade: escreva "Examine o fusível", e não "O fusível deve estar queimado". As substituições dos outros auxiliares estão em [Verbos de modo e hesitação](substituicoes.md#verbos-de-modo-e-hesitação).
- Em um procedimento, use o imperativo na forma de "você": "Abra", "Remova", "Execute". Não use a forma de "tu" ("Abre", "Remove"). Não misture as duas formas.

## Frases

- Use a ordem direta: sujeito, verbo, complemento. Escreva "Os dados do sensor chegam ao sistema", e não "Ao sistema chegam os dados do sensor".
- Evite orações intercaladas longas entre o sujeito e o verbo. Divida em duas frases.
- Evite duplos negativos ("não é impossível", "não deixe de verificar"). Escreva na forma afirmativa direta ("pode ocorrer", "verifique").
- Evite ambiguidade com "seu/sua" e com "que" distante do referente: escreva "O serviço pediu ao worker para limpar os dados do worker", e não "para limpar seus dados". Aproxime o complemento do termo a que se refere ou divida a frase.
- Mantenha a conjunção "que" e o sujeito. Escreva "Se os arquivos estiverem no diretório, remova os arquivos", e não "Se no diretório, remova-os".
- Use um artigo ou um pronome demonstrativo antes de um substantivo específico: "Reinicie o serviço." Um substantivo genérico não precisa de artigo: "Arquivos de log ocupam espaço em disco." Um nome com identificador também não precisa de artigo: "porta 8080", "issue 42".
- Não use mais de três complementos com "de" em sequência. Escreva "a latência das consultas do banco", e não "a medição da latência das consultas do banco de dados do serviço". Divida a frase quando necessário.
- Quando um nome técnico tiver mais de quatro palavras, escreva o nome completo uma vez, com a sigla entre parênteses. Depois, use a sigla.
- Não use mesóclise. Coloque o pronome oblíquo de forma simples. Se o pronome oblíquo deixar a frase confusa, repita o substantivo: escreva "Remova a tampa do painel. Limpe a tampa.", e não "Remova a tampa do painel e limpe-a."
- Nunca use "isso" ou "o que" solto para apontar para uma oração inteira. Acompanhe com um substantivo ("essa falha", "esse ajuste") ou repita o sujeito. Coloque "apenas", "somente" e "não" logo ao lado do termo que modificam.
- A preposição "com" pode deixar o sentido confuso. Escreva "Use a flag `--force` para substituir o arquivo", e não "Substitua o arquivo com a flag `--force`".
- Use "você" como forma de tratamento em todo o texto. Não misture "você", "o usuário" e "o senhor" no mesmo documento.
- Não use formas coloquiais. Escreva "para", e não "pra". Escreva "está", e não "tá". Escreva "você", e não "vc".

## Palavras

- Use a ortografia oficial do português do Brasil (Acordo Ortográfico de 1990 e VOLP).
- Use cada palavra com um único sentido. "Verificar" significa "examinar para saber se está correto", e não "ocorrer". As armadilhas de sentido estão em [`substituicoes.md`](substituicoes.md#armadilhas-de-sentido).
- Prefira o termo em português quando ele existe e é comum na área ("excluir", e não "deletar"; veja mais em [Estrangeirismos desnecessários](substituicoes.md#estrangeirismos-desnecessários)). Mantenha o termo estrangeiro quando ele é o nome técnico comum ("firewall", "commit", "deploy") ou o nome oficial de um produto, comando ou botão.
- Não use palavras de excesso formal ("outrossim", "supracitado", "efetivação"). Use as substituições de [`substituicoes.md`](substituicoes.md).

## Avisos de segurança

As palavras dos avisos em português são estas. As regras estão em [Safety notices](../general.md#safety-notices).

- "ADVERTÊNCIA" corresponde a WARNING.
- "CUIDADO" corresponde a CAUTION.
- "NOTA" corresponde a NOTE.
- Se o projeto obedece a uma norma de sinalização brasileira (por exemplo, ABNT), use as palavras da norma.
- Exemplo: "CUIDADO: Não desligue o servidor durante a atualização do firmware. A interrupção pode danificar a placa."

## Pontuação e contagem de palavras

- Use o hífen conforme a ortografia oficial ("micro-ondas", "porta-voz").
- Na prosa, use a vírgula como separador decimal e um espaço entre o número e a unidade: "2,5 s", "512 MB". Em código, em comandos e em valores de configuração, mantenha o formato original: `timeout: 2.5`.
- As contrações da gramática ("do", "na", "pelo", "ao") contam como uma palavra.

## Lista de verificação

- [ ] Somente as formas verbais permitidas. Nenhum gerúndio como verbo, tempo composto ou futuro do pretérito.
- [ ] Nenhuma voz passiva ("ser" + particípio ou "-se") com agente conhecido ou em procedimento.
- [ ] Imperativo na forma de "você" em todos os procedimentos.
- [ ] Ordem direta. Artigos, sujeito e "que" presentes. Sem orações intercaladas longas, duplos negativos ou "seu"/"que" ambíguos.
- [ ] No máximo três complementos com "de" em sequência.
- [ ] Nenhuma mesóclise e nenhuma forma coloquial.
- [ ] Termo em português quando ele existe e é comum.
- [ ] Ortografia oficial do Acordo de 1990.
- [ ] Na prosa, vírgula decimal e espaço entre o número e a unidade. Em código, o formato original.
- [ ] Cada substituição mantém o sentido da fonte ([armadilhas](substituicoes.md#armadilhas-de-sentido)).
