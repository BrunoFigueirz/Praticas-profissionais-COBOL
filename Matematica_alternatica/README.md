## ESTUDO DE MATEMATICA ALTERNATIVA EM COBOL

Programa em COBOL que calcula o subtotal e o total de uma compra com desconto, divide o valor em parcelas (com o resto) e converte segundos em horas, minutos e segundos. Feito para praticar `MULTIPLY`, `SUBTRACT`, `DIVIDE ... REMAINDER`, `ROUNDED` e a organização do código em parágrafos com `PERFORM`.

## TECNICAS E FERRAMENTAS USADAS

- **FERRAMENTAS:** COBOL, GnuCOBOL, VS Code
- **Comandos praticados:** `MULTIPLY, GIVING, SUBTRACT, DIVIDE, REMAINDER, ROUNDED e PERFORM`

## VARIÁVEIS

| Variável                 | Função | dígitos inteiros | PIC      |
|-------------------------|---------|---------|----------|
| WS-PRECO | Armazena o preço do produto     | 3       | `9(03)V99 VALUE 0.`   |
| WS-PRODUTOS          | Armazena a quantidade de produtos   | 3      | `9(03) VALUE 0.`  |
| WS-PARCELAS          | Armazena a quantidade de parcelas   | 5      | `9(05)V99 VALUE 0.`  |
| WS-TOTAL             | Recebe o valor da subtração arredondada entre WS-VALOR-DESCONTO e WS-SUBTOTAL      | 3       | `9(03)V99 VALUE 0.`   |
| WS-VALOR-DESCONTO    | Recebe o valor do desconto que vai ser aplicado   | 2       | `9(02)V99 VALUE 0.`   |
| WS-VALOR-PARCELA             | Recebe o valor da parcela entre WS-TOTAL e WS-PARCELAS      | 3       | `9(03)V99 VALUE 0.`   |
| WS-RESTO             | Pega o resto do resultado do calculo de WS-TOTAL e WS-PARCELAS     | 3       | `PIC 9(03)V99  VALUE 0.`   |
| WS-SUBTOTAL             | Recebe o valor da multiplicação arredondada entre WS-PRODUTOS e WS-PRECO      | 3       | `PIC 9(03)V99  VALUE 0.`   |

## Variáveis de exibição

Campos editados (`PIC Z(2)9.99`): só servem para mostrar o valor na tela
com ponto decimal e sem zeros à esquerda. O cálculo é feito nos campos
numéricos normais, e o `MOVE` para o campo editado acontece na hora do
`DISPLAY`.

| Variável | Mostra o valor de |
|---|---|
| WS-PRECO-ED | WS-PRECO |
| WS-SUBTOTAL-ED | WS-SUBTOTAL |
| WS-TOTAL-ED | WS-TOTAL |
| WS-PARCELA-ED | WS-VALOR-PARCELA |
| WS-RESTO-ED | WS-RESTO |

## Variáveis do item C da atividade

Converte 98765 segundos em horas, minutos e segundos com DIVIDE ... REMAINDER encadeado. O FILLER coloca os : dentro do layout de WS-TEMPO, então um único DISPLAY já mostra 27:26:05.

| Variável                 | Função | dígitos inteiros | PIC      |
|-------------------------|---------|---------|----------|
| WS-TOTAL-SEGUNDOS | Armazena o valor total em segundos     | 5       | `PIC 9(05) VALUE 98765.`   |
| WS-RESTO-TEMPO          | Recebe o resto da divisão entre WS-TOTAL-SEGUNDOS e 3600 (quantidade de segundos por hora) para dividir por 60 e transformar em minutos  | 5      | `PIC 9(05).`  |
| WS-TEMPO          | Variável de grupo, que junta horas, minutos e segundos, com os :, para exibir tudo de uma vez   | ---      | `---`  |
| WS-HORAS             | Armazena a quantidade de horas da divisão entre  WS-TOTAL-SEGUNDOS e 3600 | 2       | `9(02).`   |
| WS-MINUTOS    | Armazena a quantidade de minutos da divisão de WS-RESTO-TEMPO por 60   | 2       | `9(02).`   |
| WS-SEGUNDOS             | Recebe o resto da divisão de WS-RESTO-TEMPO por 60      | 2       | `9(02).`   |

## Fluxo do programa

| Parágrafo | O que faz |
|---|---|
| 0000-PRINCIPAL | Só chama os outros, em ordem |
| 1000-INICIALIZAR | Carrega os valores de teste (preço, desconto, produtos, parcelas) |
| 2100-CALCULAR-DESCONTO | Multiplica preço × produtos e subtrai o desconto |
| 2200-CALCULAR-PARCELAS | Divide o total pelas parcelas, guardando o resto |
| 2300-CALCULAR-TEMPO | Converte segundos em horas, minutos e segundos |
| 3000-EXIBIR | Move os resultados para os campos editados e mostra na tela |

## Como rodar

No terminal, use:

```bash
Windows:
cobc -x Matalt.cbl
.\Matalt.exe
```

## Saída esperada

```
======== MERCADO ========
PRECO UNITARIO:  49.90
SUBTOTAL:       149.70
TOTAL:          139.70
PARCELA (4X):    34.92
RESTO:            0.02
=========================
========= TEMPO =========
TOTAL EM SEGUNDOS: 98765
DIVIDIDO EM HH:MM:SS 27:26:05
=========================
```

## Erros que cometi

- **Cálculo dentro de campo editado.** Usei `GIVING WS-PRECO-ED`. O resultado
  ficou no campo de exibição, o campo numérico não mudou e as contas seguintes
  deram valores errados. Campo editado é só para mostrar: calculo no numérico
  e faço o `MOVE` na hora do `DISPLAY`.
- **Parcela saiu `00034`.** Guardei o `DIVIDE` num campo sem casas decimais e
  no próprio divisor. Criei `WS-VALOR-PARCELA 9(03)V99` e usei `REMAINDER`.
