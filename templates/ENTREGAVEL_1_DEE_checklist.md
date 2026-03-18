# Checklist de Validação: Feature Mapping

## Prompt simples

```markdown
Crie um checklist para validar se um artefato de feature mapping foi bem escrito com base nesses artigos:

* <https://plantuml.com/mindmap-diagram>
* <https://johnfergusonsmart.com/feature-mapping-a-simpler-path-from-stories-to-executable-acceptance-criteria/>
* <https://johnfergusonsmart.com/feature-mapping-a-lightweight-requirements-discovery-practice-for-agile-teams/>
```

## 1. Estrutura e Sintaxe (Foco em PlantUML)

* [ ] **Nó Central Claro:** O mapa mental começa com um nó central que representa a funcionalidade (Feature) ou a História de Usuário (User Story) em análise?
* [ ] **Hierarquia de Níveis:** A estrutura utiliza a indentação correta (no PlantUML, o uso de `*`, `**`, `***` ou `+`, `-`) para separar claramente os níveis de abstração?
* [ ] **Direcionamento Visual:** O mapa está organizado de forma que o fluxo principal seja facilmente distinguível das variações e regras de negócio?
* [ ] **Legibilidade:** O texto nos nós é conciso? (Evite parágrafos; use frases curtas e verbos de ação).

## 2. Elementos Fundamentais (Foco em John Ferguson Smart)

* [ ] **Atores Identificados:** O mapa identifica claramente *quem* interage com o sistema naquele contexto?
* [ ] **Caminho Feliz (Golden Path):** Existe um ramo principal que descreve a sequência de passos para o sucesso da tarefa sem interrupções ou erros?
* [ ] **Variações e Exceções:** Foram mapeados ramos secundários para caminhos alternativos, erros de validação ou condições de contorno?
* [ ] **Regras de Negócio (Business Rules):** As regras que governam o comportamento (os "Porquês") estão explicitamente conectadas aos passos ou consequências?
* [ ] **Consequências (Outcomes):** O mapa mostra claramente o valor entregue ou o estado final do sistema após as ações (o "Então" do BDD)?

## 3. Qualidade do Conteúdo e Descoberta

* [ ] **Exemplos Concretos:** Em vez de termos genéricos, o mapa contém exemplos reais (ex: "Usuário com saldo negativo" em vez de apenas "Erro de saldo")?
* [ ] **Linguagem Ubíqua:** Os termos utilizados no mapa mental são os mesmos utilizados pelo negócio e pela equipe técnica?
* [ ] **Foco na Intenção:** O mapeamento foca no *que* o usuário quer realizar e não apenas nos detalhes técnicos de implementação da interface (UI)?
* [ ] **Nível de Detalhe Adequado:** O mapa é detalhado o suficiente para gerar cenários de teste, mas simples o suficiente para ser lido em poucos minutos?

## 4. Preparação para Automação (Rumo ao Gherkin)

* [ ] **Mapeamento "Dado/Quando/Então":** É fácil identificar os contextos (Given), ações (When) e resultados (Then) a partir dos ramos do mapa?
* [ ] **Critérios de Aceitação:** Cada extremidade do mapa (os nós folha) pode ser facilmente convertida em um critério de aceitação ou um cenário de teste?

## Exemplo de Estrutura Esperada (PlantUML)

Se o seu artefato seguir este padrão, ele passará na maioria dos itens do checklist:

```plantuml
@startmindmap
* Finalizar Compra
** Ator: Cliente Logado
** Fluxo Principal (Golden Path)
*** Adicionar itens ao carrinho
*** Informar endereço
*** Escolher Cartão de Crédito
*** Confirmar Pagamento
**** Sistema envia e-mail de confirmação
** Variações / Regras de Negócio
*** Cartão de Crédito Recusado
**** Exibir mensagem de erro
**** Permitir troca de forma de pagamento
*** Item sem estoque
**** Impedir finalização
**** Sugerir item similar
@endmindmap
```

## Dica de Ouro

O Feature Mapping é uma **atividade de design**. Se o seu mapa mental estiver muito "poluído" ou difícil de explicar para alguém que não participou da sessão, ele provavelmente precisa ser simplificado ou dividido em histórias menores. O objetivo principal, segundo John Ferguson Smart, é a **compreensão compartilhada**.