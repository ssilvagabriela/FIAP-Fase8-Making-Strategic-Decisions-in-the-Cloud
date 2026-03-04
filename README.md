# Fase 8 – Making Decisions in the Cloud (FIAP)

Projeto acadêmico da Fase 1, focado em transformar a empresa de e-commerce **Melhores Compras** em uma organização **data-driven**. O trabalho integra modelagem de dados dimensional para suporte à decisão e planejamento de infraestrutura em nuvem (Cloud Computing).

Este projeto demonstra competências em **Business Intelligence (BI)**, arquitetura de dados analíticos e estimativa de custos operacionais em escala.

---

## Sobre o Projeto

O desafio consistiu em realizar:

1. **Data Mart de Estoque**
Criação de uma estrutura analítica robusta para resolver a falta de visão consolidada sobre o saldo e situações de estoque nos centros de distribuição.

  - **Modelagem Dimensional:** Desenvolvimento de um modelo no padrão **Star Schema** focado no assunto "estoque".
  - **Perguntas de Negócio:** O modelo foi projetado para responder a indicadores críticos como:
      - Tempo médio de reposição por categoria.
      - Taxa de rotatividade do estoque por produto e unidade.
      - Valores financeiros de estoque agrupados geograficamente.
      - Impacto de promoções e sazonalidade.
  - **Scripts Técnicos:** Geração de scripts DDL para criação e remoção de tabelas e documentação via dicionário de dados.

2. **Calculadora de Preços Cloud**
Planejamento da migração de dados e aplicações para a nuvem, estimando o investimento mensal necessário.
  - **Dimensionamento de Infraestrutura:** Configuração de servidores Windows (2 VMs) e Linux (4 VMs) com especificações mínimas de 4 núcleos e 32GB de RAM.
  - **Gestão de Armazenamento:** Estimativa para 5TB de dados estruturados e 2TB não estruturados, divididos entre _hot_ e _cold storage_.
  - **Projeção de Crescimento:** Análise de escalabilidade prevendo um crescimento linear de **30% ao ano** em dados e transações.
  - **Comparativo de Provedores:** Comparação entre dois grandes players (ex: AWS e Azure) para selecionar o melhor custo-benefício.

---

## Estrutura do Repositório

```

/datamart
  ├── modelo-dimensional-fisico.pdf  → Desenho do Star Schema
  ├── cria.sql                       → Script DDL de criação das tabelas
  ├── apaga.sql                      → Script DDL de limpeza do ambiente
  ├── dicionario-de-dados.pdf        → Descrição de dimensões, fatos e atributos
/cloud
  ├── calculo.xls                    → Memória de cálculo e projeção de 30%
  ├── orcamentos.pdf                 → Comparativo e justificativa dos provedores
README.md                            → Documento atual
componentes.txt                      → Identificação do grupo

```

---

## Modelagem Dimensional
As tabelas foram projetadas para garantir a integridade histórica e agilidade nas consultas:

  - **Tabela Fato:** Centraliza as métricas de estoque e vendas.
  - **Dimensões:** Incluem dados detalhados de **Produtos** (SKU, marca, cor), **Centros de Distribuição** (capacidade, localização), **Fornecedores** (confiabilidade) e **Categorias** (segmento e prioridade).
  - **Rastreabilidade:** Utilização de _Surrogate Keys_ e atributos de origem para garantir a conexão com o modelo OLTP original.

---

## Análise de Nuvem (Cloud)
A migração foca na transição de um modelo de aquisição de hardware (CAPEX) para despesas operacionais (OPEX):

  - **Escalabilidade:** Uso de elasticidade rápida para atender à demanda de 50.000 pedidos diários.
  - **Tipos de Armazenamento:** Implementação de armazenamento em blocos e objetos para arquivos estruturados e não estruturados.
  - **Custos:** Utilização das calculadoras oficiais para prever o impacto financeiro de servidores Windows e Linux sob demanda.

---

## Conteúdos Abordados na Fase

Os temas estudados na trilha incluem:

- Business Intelligence e Modelagem Dimensional
- Arquiteturas de Data Warehousing (Kimball vs Inmon)
- Padrões Star Schema e Snowflake
- Fundamentos de Cloud Computing (IaaS, PaaS, SaaS)
- Modelos de Implementação (Pública, Privada, Híbrida)
- Segurança e Infraestrutura Global em Nuvem

---

## Integrantes do Grupo

- Carlos Vinícius Rodrigues Silva  
- Gabriela Sena da Silva  
- Gustavo Almeira Scardini  
- Tatiana Espinola  
- Vitor Fernandes Antunes  

---

## 📩 Contato

**Gabriela Sena da Silva**  

🔗 LinkedIn: https://www.linkedin.com/in/gabrielasena  

📧 gabisena@outlook.com  


Se quiser conversar sobre modelagem dimensional, SQL, Business Intelligence ou arquitetura Cloud, será um prazer!
