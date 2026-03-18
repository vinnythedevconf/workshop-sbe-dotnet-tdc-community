#language:pt
# <https://cucumber.io/blog/bdd/keep-your-scenarios-brief/>
# <https://medium.com/hackernoon/stop-writing-reactive-gherkin-scenarios-go-outside-in-5446718fc1a3>

@versao:1.0.0
Funcionalidade: coordenação define grade da trilha

* Sistema: The Developer Conference - TDC
* Dor: excesso de submissões pode prejudizar a qualidade da grade da trilha
* Objetivo: máxima participação de congressistas e de patrocinadores na edição TDC Floripa 2026
* Atores: coordenação de trilha, coordenador de trilha
    * vinny é coordenador de trilha de IA e tem 15 anos de experiência em coordenação de trilhas, é engenheiro de software e já também coordena a trilha de workshops
    * caio é coordenador de trilha de IA e está coordenando pela primeira vez, é mestre em IA já participou do evento como palestrante e voluntário
* Impacto: promove participação máxima de congressistas em sua trilha
* Narrativa: 500 submissões na trilha de IA e 5 semanas para definir a grade

@revisada
Regra: coordenador avalia submissão
    * coordenador 
        * escolhe uma submissão para avaliar
        * define critérios para análise
        * analisa dados da palestra 
        * analisa histórico da trilha
        * considera orientações da organização de evento
        * considera nota dos demais coordenadores de trilha
    * nota da submissão deve ser definida
    * posição no ranking deve ser calculada
    * tempo de análise em minutos deve ser identificado

    @revisado @negocio @engenharia @qualidade @ux @agilidade @devops @suporte
    Cenário: vinny avalia submissão bem definida
        Dado que o vinny escolheu a submissão sobre agentes de IA em robótica
        E que ele definiu como critérios para análise: título, assunto, organização do tempo, empresa, notas dos palestrantes, notas de palestras do assunto
        E que ele analisou os dados da palestra: agentes inteligentes na entrega de mercadorias com drones; case de um dos maiores marketplaces da américa latina; projeto opensource para criar seu próprio agente;SWOT
        E que os palestrantes nunca palestraram no evento
        E que os palestrantes tinham canal no Youtube com 200K inscritos e mais de 200 videos publicados
        E que o assunto nunca foi apresentado na trilha
        E que não existia outra palestra da mesma empresa
        E que os dados não feriram o código de ética do evento
        E que ele identificou as notas 9, 8 e 10 dos outros coordenadores de trilha
        Então vinny deve ter definido a nota 9/10 para a submissão
            E a posição no ranking da submissão deve ser 10 de 500
            E o tempo de análise deve ter sido de 10 minutos

    @revisao-pendente @negocio
    Cenário: vinny avalia submissão mal definida
        Dado que o vinny escolheu a submissão sobre fundamentos da IA
        E que ele definiu como critérios para análise: título, assunto, organização do tempo, empresa, notas dos palestrantes, notas de palestras do assunto
        E que ele analisou os dados da palestra: fine tuning, machine learning, RAG, redes neurais; sem exemplos apenas slides; sem storytelling
        E que o palestrante teve nota 3/5 em outras 2 aprovações
        E que o assunto já tinha sido apresentado em várias edições anteriores do evento
        E que as notas de palestras semelhantes vinham reduzindo
        E que não existia outra palestra da mesma empresa
        E que os dados não feriam o código de ética do evento
        E que o ele identificou as notas 0, 4 e 5 dos outros coordenadores de trilha
        Então vinny deve ter definido a nota 5/10 para a submissão
            E a posição no ranking da submissão deve ser 450 de 500
            E o tempo de análise deve ter sido de 2 minutos

@priorizacao-pendente
Regra: coordenação define palestras da trilha
@priorizacao-pendente
Regra: coordenação define painel da trilha
@priorizacao-pendente
Regra: coordenação comunica grade para organização do evento
@pendente
Regra: organização do evento publica grade da trilha