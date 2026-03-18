#language: pt
# <https://cucumber.io/blog/bdd/keep-your-scenarios-brief/>
# <https://medium.com/hackernoon/stop-writing-reactive-gherkin-scenarios-go-outside-in-5446718fc1a3>

Funcionalidade: operador devolve troco

* Sistema: Pague Bem
* Dor: erro no troco devolvido
* Objetivo: aumentar faturamento em 20% e aumentar taxa de satisfação dos clientes para promotores
* Ator: operador de caixa
* Impacto: estimular mais consumo e realiza a venda corretamente
* Narrativa: 30% dos pagamentos no interior de São Paulo estão sendo feitos em dinheiro. No horário de pico mais de 30 pessoas na fila. Identificar quais notas e moedas devolver precisa ser feito rapidamente.

* Carlos é um operador de caixa em período de treinamento. Está terminando o ensino fundamental e tem dificuldades com matemática. 
* Marcelo é um operador de caixa experiente. Ele tem ensino médio completo e é muito bom com números. Pretende ser gerente de loja e está estudando para passar em contabilidade.

Regra: 1 devolução correta do troco

Dúvida 1.2.1: O que deve acontecer se o operador não tiver notas ou moedas suficientes para devolver o troco?

    Cenário: 1.1 O troco é devolvido corretamente pois o caixa tem saldo suficiente 
        Dado que o caixa do operador Carlos tem 1 nota de 2,00 e 9 moedas de 0,01
        Quando o troco a ser devolvido é de 1,99
        Então o operador deve devolver 1 nota de 2,00 e 9 moedas de 0,01
            E o operador deve atualizar a quantidade de notas e moedas no caixa
            E o saldo do caixa deve permanece consistente
            E a atuação do operador deve ser considerada de acordo com o esperado
    Cenário: 1.2 O troco é devolvido corretamente mediante pedido de mais notas e moedas
        Dado que o caixa do operador Carlos tem 0 nota de 2,00 e 0 moedas de 0,01
        Quando o troco a ser devolvido é de 1,99
        Então o operador deve pedir 1 nota de 2,00 e 9 moedas de 0,01
            E o operador deve devolver 1 nota de 2,00 e 9 moedas de 0,01
            E o operador deve atualizar a quantidade de notas e moedas no caixa
            E o saldo do caixa deve permanece consistente
            E a atuação do operador deve ser considerada de acordo com o esperado

Regra: 2 devolução incorreta do troco

    Cenário: 2.1 O troco é devolvido incorretamente mas o caixa tem saldo suficiente
        Dado que o caixa do operador Carlos tem 2 notas de 2,00 e 9 moedas de 0,01
        Quando o troco a ser devolvido é de 1,99
            E o operador devolve 2 notas de 2,00 e 0 moedas de 0,01
        Então o operador deve atualizar a quantidade de notas e moedas no caixa
            E o saldo do caixa deve indicar inconsistência
            E o operador deve ser notificado para corrigir o erro

Regra: 3 inconsistência notificada

    Cenário: 3.1 o operador é notificado para corrigir o erro
        Dado que o caixa do operador Carlos tem 2 notas de 2,00 e 9 moedas de 0,01
        Quando o troco a ser devolvido é de 1,99
            E o operador devolve 2 notas de 2,00 e 0 moedas de 0,01
        Então o operador deve atualizar a quantidade de notas e moedas no caixa
            E o saldo do caixa deve indicar inconsistência
            E o operador deve ser notificado para corrigir o erro

    Cenário: 3.2 o operador NÃO é notificado para corrigir o erro antes do cliente sair da loja

        Dúvida 3.2.1: o que deve acontecer se o cliente sair da loja sem que o operador seja notificado para corrigir o erro?