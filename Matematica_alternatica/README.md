## ESTUDO DE MATEMATICA ALTERNATIVA EM COBOL

Programa em COBOL que calcula o subtotal e o total de uma compra com desconto, divide o valor em parcelas (com o resto) e converte segundos em horas, minutos e segundos. Feito para praticar `MULTIPLY`, `SUBTRACT`, `DIVIDE, REMAINDER`, `ROUNDED` e a organização do código em parágrafos com `PERFORM`.

## TECNICAS E FERRAMENTAS USADAS

- **Linguagem:** COBOL
- **IDE:** VScode
- **MULTIPLY, GIVING, SUBTRACT, DIVIDE, REMAINDER, ROUNDED e PERFORM**

## VARIÁVEIS

| Variável                 | Função | dígitos inteiros | PIC      |
|-------------------------|---------|---------|----------|
| WS-PRECO | Armazena o preço do produto     | 3       | `9(03)V99 VALUE 0.`   |
| WS-PRODUTOS          | Armazena a quantidades de produtos   | 3      | `9(03) VALUE 0.`  |
| WS-PARCELAS          | Armazena a quantidade de parcelas   | 5      | `9(05)V99 VALUE 0.`  |
| WS-TOTAL             | Recebe o valor da subtração arrendondada entre WS-VALOR-DESCONTO e WS-SUBTOTAL      | 3       | `9(03)V99 VALUE 0.`   |
| WS-VALOR-DESCONTO    | Recebe o valor do desconto que vai vai ser aplicado nos calculos   | 2       | `9(02)V99 VALUE 0.`   |
| WS-VALOR-PARCELA             | Recebe o valor da parcela arrendondada entre WS-TOTAL e WS-PARCELAS      | 3       | `9(03)V99 VALUE 0.`   |
| WS-RESTO             | Pega o resto do resultado do calculo arredondado de WS-TOTAL e WS-PARCELAS     | 3       | `PIC 9(03)V99  VALUE 0.`   |
| WS-SUBTOTAL             | Recebe o valor da multiplicação arrendondada entre WS-PRODUTOS e WS-PRECO      | 3       | `PIC 9(03)V99  VALUE 0.`   |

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

Essa parte por mais que seja diferente da anterior serviu para a pratica do projeto, servindo para transferir tempo de segundos para um formato de `HH:MM:SS` e organizando ele automaticamente sem necessidade de organizar na parte de exibição do sistema, onde o `FILLER` foi usado para fazer referencias aos `:` sem consumir a memoria com uma variável disnecessaria.

| Variável                 | Função | dígitos inteiros | PIC      |
|-------------------------|---------|---------|----------|
| WS-TOTAL-SEGUNDOS | Armazena o valor total em segundos     | 5       | `PIC 9(05) VALUE 98765.`   |
| WS-RESTO-TEMPO          | Recebe o resto da divisão entre WS-TOTAL-SEGUNDOS e 3600 (quantidade de segundos por hora) para dividir por 60 e transformar em minutos  | 5      | `PIC 9(05).`  |
| WS-TEMPO          | Variável de grupo, servindo para armazenar as demais da organização   | ---      | `---`  |
| WS-HORAS             | Armazena a quantidade de horas da divisão entre  WS-TOTAL-SEGUNDOS e 3600 | 3       | `9(03)V99 VALUE 0.`   |
| WS-MINUTOS    | Armazena a quantidade de horas da minutos entre  WS-RESTO-TEMPO e 60   | 2       | `9(02)V99 VALUE 0.`   |
| WS-SEGUNDOS             | Recebe o resto do valor de WS-MINUTOS da divisão entre WS-RESTO-TEMPO e 60      | 3       | `9(03)V99 VALUE 0.`   |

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
- No terminal use:
- cobc -x Matalt.cbl
- .\Matalt.exe

## Saída esperada
