# Checklist de Validação: Especificação Executável

## 1. Brevidade e Foco (Foco no Cenário)

* [ ] **Cenários Curtos:** Cada cenário tem, idealmente, menos de 10 linhas de passos? (Cenários longos dificultam a leitura e a manutenção).
* [ ] **Propósito Único:** O cenário testa apenas **uma** regra de negócio ou comportamento?
* [ ] **Detalhes Incidentais Removidos:** Foram removidos dados que não influenciam o resultado do teste? (Ex: CPF, RG ou endereços específicos, a menos que a regra seja sobre o formato desses campos).
* [ ] **Uso de Background (Contexto):** Se vários cenários compartilham os mesmos passos de "Dado", eles foram movidos para a seção `Background`?
* [ ] **Abstração de Tabelas:** Se houver tabelas (Data Tables), elas são pequenas e fáceis de ler, ou poderiam ser simplificadas?

## 2. Abstração e Intenção de Negócio (Foco "Outside-In")

* [ ] **Estilo Declarativo (o quê) vs. Imperativo (como):** O cenário foca no objetivo do usuário e não nos cliques da interface?
  * *Ruim:* "Eu clico no botão azul", "Eu digito no campo X".
  * *Bom:* "Eu finalizo a compra", "Eu me autentico no sistema".
* [ ] **Linguagem Ubíqua:** Os termos usados no Gherkin são os mesmos que o Especialista de Negócio (Product Owner) utiliza no dia a dia?
* [ ] **Independência de Tecnologia:** O arquivo `.feature` sobreviveria se você mudasse a interface de Web para um Aplicativo Mobile ou API?
* [ ] **Foco no Resultado (Outcome):** O passo "Então" descreve um valor de negócio ou uma mudança de estado visível para o usuário, em vez de apenas uma mensagem técnica?

## 3. Estrutura e Sintaxe Gherkin

* [ ] **Título Descritivo:** O título do cenário (Scenario) deixa claro o que está sendo validado sem precisar ler os passos?
* [ ] **Uso correto de Dado/Quando/Então:**
  * **Dado (Given):** Define o estado inicial/pré-condição?
  * **Quando (When):** Descreve a ação principal do usuário?
  * **Então (Then):** Descreve a observação do resultado?
* [ ] **Conectivos (E/Mas):** Estão sendo usados para evitar a repetição excessiva de palavras-chave no início da linha?
* [ ] **Tags Organizacionais:** O arquivo possui tags (ex: `@regressao`, `@checkout`) para facilitar a execução seletiva dos testes?

## Exemplo de Refatoração (Aplicação do Checklist)

**Antes (Reativo e Imperativo):**

```gherkin
Cenário: Testar login
  Dado que estou na página "www.site.com/login"
  Quando eu digito "usuario@teste.com" no campo "email"
  E eu digito "senha123" no campo "password"
  E eu clico no botão "Login"
  Então eu devo ver o texto "Bem-vindo, Usuário" no topo da página
```

**Depois (Outside-In e Conciso):**

```gherkin
Cenário: Login realizado com sucesso
  Dado o cliente registrado Jackson, recém registrado
  Quando ele realiza o login com credenciais válidas
  Então ele deve ter acesso à sua área personalizada
```

### Por que usar este checklist?

Ao seguir esses pontos, você garante que o BDD não seja apenas uma "automação de testes disfarçada", mas sim uma **ferramenta de documentação viva**. Cenários escritos "de fora para dentro" (Outside-In) forçam a equipe a entender o valor de negócio antes de se preocupar com a implementação técnica.
