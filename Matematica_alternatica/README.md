## ESTUDO DE MATEMATICA ALTERNATICA EM COBOL

Esse programa foi feito com a finalidade de aprendizado de cobol, para melhor a base de conhecimentos estruturada e forte, sendo o segundo exercicio de 5, com melhoraras de codigo comparado aos anteriores que tem um tempo de dois meses de espaço desse projeto para os anteriores, pretendo melhorar eles futuramente após terminar essas atividades ou outras futuramente, breve mas vem, em quesito melhoras atualmente estou usando um sistema de organização por blocos, desde as variaveis dividindo as variaveis de exibição, trabalho matemático e entrada de dados gerais, além de divisão por PEAFORMS de acordo com as convenções de negocios.

## TECNICAS USADAS

- **Linguagem:** COBOL
- **IDE:** VScode

## VARIAVEIS

| Variavel                 | Função | Tamanho | PIC      |
|-------------------------|---------|---------|----------|
| WS-PRECO | Armazena o preço do produto     | 3       | `9(03)V99 VALUE 0.`   |
| WS-PRODUTOS          | Armazena a quantidades de produtos   | 3      | `9(03) VALUE 0.`  |
| WS-PARCELAS          | Armazena a quantidade de parcelas   | 5      | `9(05)V99 VALUE 0.`  |
| WS-TOTAL             | Recebe o valor da subtração arrendondada entre WS-VALOR-DESCONTO e WS-SUBTOTAL      | 3       | `9(03)V99 VALUE 0.`   |
| WS-VALOR-DESCONTO    | Recebe o valor do desconto que vai vai ser aplicado nos calculos   | 2       | `9(02)V99 VALUE 0.`   |
| WS-VALOR-PARCELA             | Recebe o valor da parcela arrendondada entre WS-TOTAL e WS-PARCELAS      | 3       | `9(03)V99 VALUE 0.`   |
| WS-RESTO             | Pega o resto do resultado do calculo arredondado de WS-VALOR-PARCELA     | 5       | `PIC 9(03)V99  VALUE 0.`   |
| WS-SUBTOTAL             | Recebe o valor da subtração arrendondada entre WS-PRODUTOS e WS-PRECO      | 5       | `PIC 9(03)V99  VALUE 0.`   |
