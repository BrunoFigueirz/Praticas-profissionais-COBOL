       IDENTIFICATION DIVISION.
       PROGRAM-ID. Matalt.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *====== ENTRADAS DE CALCULOS PARA AS CONTAS ======*
         01 WS-PRECO                PIC 9(03)V99 VALUE 0.
         01 WS-PRODUTOS             PIC 9(03)    VALUE 0.
         01 WS-PARCELAS             PIC 9(05)V99 VALUE 0.
         01 WS-TOTAL                PIC 9(03)V99 VALUE 0.
         01 WS-VALOR-DESCONTO       PIC 9(02)V99 VALUE 0.
         01 WS-VALOR-PARCELA        PIC 9(03)V99 VALUE 0.
      
      *===== TRABALHO MATEMATICO ======*
         01 WS-RESTO               PIC 9(03)V99  VALUE 0.
         01 WS-SUBTOTAL            PIC 9(03)V99  VALUE 0.

      *===== VARIAVEIS DE EXIBIÇÃO ======*
         01 WS-PARCELA-ED          PIC Z(2)9.99.
         01 WS-RESTO-ED            PIC Z(2)9.99.
         01 WS-SUBTOTAL-ED         PIC Z(2)9.99.
         01 WS-PRECO-ED            PIC Z(2)9.99.
         01 WS-TOTAL-ED            PIC Z(2)9.99.

      *===== ATIVIDADE ITEM C ======*
         01 WS-TOTAL-SEGUNDOS      PIC 9(05)     VALUE 98765.
         01 WS-RESTO-TEMPO         PIC 9(05).

         01 WS-TEMPO.
            05 WS-HORAS            PIC 9(02).
            05 FILLER              PIC X VALUE ":".
            05 WS-MINUTOS          PIC 9(02).
            05 FILLER              PIC X VALUE ":".
            05 WS-SEGUNDOS         PIC 9(02).
         

       PROCEDURE DIVISION.
      *====== ATRIBUICAO DE VALORES ======*
         0000-PRINCIPAL.
            PERFORM 1000-INICIALIZAR
            PERFORM 2000-PROCESSAR
            PERFORM 3000-EXIBIR
            STOP RUN.

          1000-INICIALIZAR.
            MOVE 49.90 TO WS-PRECO
            MOVE 10    TO WS-VALOR-DESCONTO
            MOVE 3     TO WS-PRODUTOS
            MOVE 4     TO WS-PARCELAS.
      * ====== PEFORMS ======*
         
         2000-PROCESSAR.
            PERFORM 2100-CALCULAR-DESCONTO
            PERFORM 2200-CALCULAR-PARCELAS
            PERFORM 2300-CALCULAR-TEMPO.
           

         2100-CALCULAR-DESCONTO.
            MULTIPLY WS-PRODUTOS BY WS-PRECO
               GIVING WS-SUBTOTAL ROUNDED
            END-MULTIPLY

            SUBTRACT WS-VALOR-DESCONTO FROM WS-SUBTOTAL
               GIVING WS-TOTAL ROUNDED
            END-SUBTRACT.

         2200-CALCULAR-PARCELAS.
            DIVIDE WS-TOTAL BY WS-PARCELAS
               GIVING WS-VALOR-PARCELA
               REMAINDER WS-RESTO
            END-DIVIDE.

      *====== DIVISÃO DE TEMPO =====*
         2300-CALCULAR-TEMPO.
            DIVIDE WS-TOTAL-SEGUNDOS BY 3600
               GIVING WS-HORAS
               REMAINDER WS-RESTO-TEMPO
            END-DIVIDE.

            DIVIDE WS-RESTO-TEMPO    BY 60
               GIVING WS-MINUTOS 
               REMAINDER WS-SEGUNDOS 
            END-DIVIDE.

         3000-EXIBIR.
            MOVE WS-PRECO         TO WS-PRECO-ED
            MOVE WS-SUBTOTAL      TO WS-SUBTOTAL-ED
            MOVE WS-TOTAL         TO WS-TOTAL-ED
            MOVE WS-VALOR-PARCELA TO WS-PARCELA-ED
            MOVE WS-RESTO         TO WS-RESTO-ED
            DISPLAY "======== MERCADO ========".
            DISPLAY "PRECO UNITARIO: " WS-PRECO-ED
            DISPLAY "SUBTOTAL:       " WS-SUBTOTAL-ED
            DISPLAY "TOTAL:          " WS-TOTAL-ED
            DISPLAY "PARCELA (4X):   " WS-PARCELA-ED
            DISPLAY "RESTO:          " WS-RESTO-ED.
            DISPLAY "=========================".
            DISPLAY "========= TEMPO =========".
            DISPLAY "TOTAL EM SEGUNDOS: " WS-TOTAL-SEGUNDOS.
            DISPLAY "DIVIDIDO EM HH:MM::SS " WS-TEMPO.
            DISPLAY "=========================".
