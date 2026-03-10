-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-03-07 02:52:33 AMT
--   site:      Oracle Database 11g
--   tipo:      Oracle Database 11g
-- predefined type, no DDL - MDSYS.SDO_GEOMETRY
-- predefined type, no DDL - XMLTYPE

create table dim_centro_distribuicao (
   sk_centro_dist              number(10) not null,
   nk_loja                     number(10) not null,
   nm_centro                   varchar2(100) not null,
   nm_sg_estado                char(2) not null,
   nm_cidade                   varchar2(100) not null,
   nm_bairro                   varchar2(100),
   nr_capacidade_armazenamento number(12,2) not null
);

comment on column dim_centro_distribuicao.sk_centro_dist is
   'Este atributo irá receber a surrogate key da dimensão CENTRO_DISTRIBUICAO. O conteúdo será numérico e sequencial.';

comment on column dim_centro_distribuicao.nk_loja is
   'Este atributo armazenará a chave natural do centro de distribuição vinda do sistema OLTP.			
';

comment on column dim_centro_distribuicao.nm_centro is
   'Este atributo contém o nome do centro de distribuição.			
';

comment on column dim_centro_distribuicao.nm_sg_estado is
   'Este atributo contém a sigla do estado onde o centro está localizado.			
';

comment on column dim_centro_distribuicao.nm_cidade is
   'Este atributo contém o nome da cidade onde o centro está localizado.			
';

comment on column dim_centro_distribuicao.nm_bairro is
   'Este atributo contém o nome do bairro onde o centro está localizado.			
';

comment on column dim_centro_distribuicao.nr_capacidade_armazenamento is
   'Este atributo armazena a capacidade máxima de armazenamento físico do centro.			
';

alter table dim_centro_distribuicao add constraint dim_centro_distribuicao_pk primary key ( sk_centro_dist );

create table dim_evento_sazonal (
   sk_evento    number(10) not null,
   nm_evento    varchar2(100) not null,
   nm_tp_evento varchar2(100) not null,
   dt_inicio    date not null,
   dt_fim       date not null,
   nm_descricao varchar2(255)
);

comment on column dim_evento_sazonal.sk_evento is
   'Este atributo irá receber a surrogate key da dimensão EVENTO_SAZONAL. O conteúdo será numérico e sequencial.';

comment on column dim_evento_sazonal.nm_evento is
   'Este atributo armazena o nome da promoção ou evento sazonal (ex: Black Friday).';

comment on column dim_evento_sazonal.nm_tp_evento is
   'Este atributo categoriza o tipo do evento comercial.';

comment on column dim_evento_sazonal.dt_inicio is
   'Este atributo armazena a data em que o evento comercial passou a vigorar.';

comment on column dim_evento_sazonal.dt_fim is
   'Este atributo armazena a data de encerramento do evento comercial.			
';

comment on column dim_evento_sazonal.nm_descricao is
   'Este atributo contém o detalhamento e regras aplicadas durante a campanha promocional.			
';

alter table dim_evento_sazonal add constraint dim_evento_sazonal_pk primary key ( sk_evento );

create table dim_fornecedor (
   sk_fornecedor      number(10) not null,
   nk_fornecedor      number(10) not null,
   nm_fornecedor      varchar2(150) not null,
   nm_sg_estado       char(2) not null,
   nm_cidade          varchar2(100) not null,
   nm_bairro          varchar2(100),
   nr_tempo_medio_ent number(2),
   nr_confiabilidade  number(2)
);

comment on column dim_fornecedor.sk_fornecedor is
   'Este atributo irá receber a surrogate key da dimensão FORNECEDOR. O conteúdo será numérico e sequencial.';

comment on column dim_fornecedor.nk_fornecedor is
   'Este atributo armazenará a chave natural do fornecedor vinda do sistema OLTP.';

comment on column dim_fornecedor.nm_fornecedor is
   'Este atributo armazena a razão social ou nome fantasia do fornecedor.';

comment on column dim_fornecedor.nm_sg_estado is
   'Este atributo contém a sigla do estado da localização geográfica do fornecedor.';

comment on column dim_fornecedor.nm_cidade is
   'Este atributo contém o nome da cidade de origem do fornecedor.';

comment on column dim_fornecedor.nm_bairro is
   'Este atributo contém o nome do bairro de origem do fornecedor.';

comment on column dim_fornecedor.nr_tempo_medio_ent is
   'Este atributo armazena o tempo médio de entrega dos pedidos em dias.';

comment on column dim_fornecedor.nr_confiabilidade is
   'Este atributo armazena a nota de confiabilidade do fornecedor em uma escala de 1 a 10.';

alter table dim_fornecedor add constraint dim_fornecedor_pk primary key ( sk_fornecedor );

create table dim_produto (
   sk_produto         number(10) not null,
   nk_produto         number(10) not null,
   nm_produto         varchar2(150) not null,
   nm_marca           varchar2(50),
   nm_cor             varchar2(30),
   nr_largura         number(8,2),
   nr_comprimento     number(8,2),
   nr_altura          number(8,2),
   nm_sku             varchar2(50) not null,
   nm_categoria       varchar2(50),
   nm_subcategoria    varchar2(50),
   nm_ds_categoria    varchar2(200),
   nm_segmento        varchar2(50),
   nm_prioridade_abas varchar2(20)
);

comment on column dim_produto.sk_produto is
   'Este atributo irá receber a surrogate key da dimensão PRODUTO. O conteúdo será numérico e sequencial e deve ser preenchido na fase de ETL.'
   ;

comment on column dim_produto.nk_produto is
   'Este atributo armazenará a chave natural (Business Key) do produto, originada do sistema transacional OLTP.';

comment on column dim_produto.nm_produto is
   'Este atributo contém o nome descritivo do produto comercializado.';

comment on column dim_produto.nm_marca is
   'Este atributo contém o nome da marca do produto.';

comment on column dim_produto.nm_cor is
   'Este atributo contém a cor predominante do produto.';

comment on column dim_produto.nr_largura is
   'Este atributo contém a dimensão de largura do produto.			
';

comment on column dim_produto.nr_comprimento is
   'Este atributo contém a dimensão de comprimento do produto.';

comment on column dim_produto.nr_altura is
   'Este atributo contém a dimensão de altura do produto.';

comment on column dim_produto.nm_sku is
   'Este atributo armazena o código SKU (Stock Keeping Unit) único do produto.';

comment on column dim_produto.nm_categoria is
   'Este atributo armazena o nome da categoria hierárquica à qual o produto pertence.';

comment on column dim_produto.nm_subcategoria is
   'Este atributo armazena o nome da subcategoria do produto.			
';

comment on column dim_produto.nm_ds_categoria is
   'Este atributo contém a descrição detalhada da categoria do produto.';

comment on column dim_produto.nm_segmento is
   'Este atributo armazena o macro segmento do produto (ex: eletrônicos, pets).';

comment on column dim_produto.nm_prioridade_abas is
   'Este atributo define a prioridade de abastecimento do produto (alta, média, baixa).';

alter table dim_produto add constraint dim_produto_pk primary key ( sk_produto );

create table dim_tempo (
   sk_tempo            number(8) not null,
   dt_completa         date not null,
   nr_semestre         number(1) not null,
   nr_trimestre        number(1) not null,
   nm_dia_semana       varchar2(20) not null,
   nr_dia              number(2) not null,
   nr_mes              number(2) not null,
   nm_hora_acesso      varchar2(8),
   fl_feriado_nacional char(1) not null,
   nm_feriado          varchar2(100)
);

comment on column dim_tempo.sk_tempo is
   'Este atributo irá receber a surrogate key da dimensão TEMPO. O conteúdo será numérico e sequencial e deve ser preenchido na fase de ETL segundo regras pré-estabelecidas.			
';

comment on column dim_tempo.dt_completa is
   'Este atributo armazenará a data completa no formato padrão. É uma informação chave preenchida na carga do ETL.			
';

comment on column dim_tempo.nr_semestre is
   'Este atributo indica a qual semestre do ano a data pertence (1 ou 2).			
';

comment on column dim_tempo.nr_trimestre is
   'Este atributo indica a qual trimestre do ano a data pertence (1 a 4).';

comment on column dim_tempo.nm_dia_semana is
   'Este atributo armazena o nome do dia da semana por extenso (ex: Segunda-feira).';

comment on column dim_tempo.nr_dia is
   'Este atributo armazena o número do dia do mês (1 a 31).';

comment on column dim_tempo.nr_mes is
   'Este atributo armazena o número do mês do ano (1 a 12).';

comment on column dim_tempo.nm_hora_acesso is
   'Este atributo armazena a faixa de horário de acesso para granularidade intraday.';

comment on column dim_tempo.fl_feriado_nacional is
   'Este atributo é um indicador (flag) do tipo S/N para identificar se a data é um feriado nacional.			
';

comment on column dim_tempo.nm_feriado is
   'Este atributo armazena o nome do feriado, caso a flag de feriado seja afirmativa.';

alter table dim_tempo add constraint dim_tempo_pk primary key ( sk_tempo );

create table ft_estoque (
   sk_tempo           number(8) not null,
   sk_produto         number(10) not null,
   sk_centro_dist     number(10) not null,
   sk_fornecedor      number(10) not null,
   sk_evento          number(10) not null,
   qtd_estoque        number(10,2),
   qtd_minimo         number(10,2),
   qtd_vendido        number(10,2),
   qtd_dias_reposicao number(4),
   vl_estoque         number(10,2)
);

comment on column ft_estoque.sk_tempo is
   'Chave estrangeira que relaciona o fato à dimensão TEMPO.';

comment on column ft_estoque.sk_produto is
   'Chave estrangeira que relaciona o fato à dimensão PRODUTO.			
';

comment on column ft_estoque.sk_centro_dist is
   'Chave estrangeira que relaciona o fato à dimensão CENTRO_DISTRIBUICAO.';

comment on column ft_estoque.sk_fornecedor is
   'Chave estrangeira que relaciona o fato à dimensão FORNECEDOR.';

comment on column ft_estoque.sk_evento is
   'Chave estrangeira que relaciona o fato à dimensão EVENTO_SAZONAL. (Pode ser nula se não houver evento).';

comment on column ft_estoque.qtd_estoque is
   'Este atributo métrico armazena a quantidade física atual de itens disponíveis no estoque.';

comment on column ft_estoque.qtd_minimo is
   'Este atributo métrico armazena a quantidade mínima de segurança exigida para o estoque do produto.';

comment on column ft_estoque.qtd_vendido is
   'Este atributo métrico armazena o total de itens que saíram do estoque devido a vendas.';

comment on column ft_estoque.qtd_dias_reposicao is
   'Este atributo métrico armazena a quantidade de dias que o fornecedor levou para repor o estoque nesta movimentação.';

comment on column ft_estoque.vl_estoque is
   'Este atributo métrico armazena o valor financeiro total correspondente à quantidade em estoque.';

alter table ft_estoque
   add constraint ft_estoque_pk
      primary key ( sk_tempo,
                    sk_produto,
                    sk_centro_dist,
                    sk_fornecedor,
                    sk_evento );

alter table ft_estoque
   add constraint fk_cd_estoque foreign key ( sk_centro_dist )
      references dim_centro_distribuicao ( sk_centro_dist );

alter table ft_estoque
   add constraint fk_esz_estoque foreign key ( sk_evento )
      references dim_evento_sazonal ( sk_evento );

alter table ft_estoque
   add constraint fk_fornecedor_estoque foreign key ( sk_fornecedor )
      references dim_fornecedor ( sk_fornecedor );

alter table ft_estoque
   add constraint fk_produto_estoque foreign key ( sk_produto )
      references dim_produto ( sk_produto );

alter table ft_estoque
   add constraint fk_tempo_estoque foreign key ( sk_tempo )
      references dim_tempo ( sk_tempo );



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             6
-- CREATE INDEX                             0
-- ALTER TABLE                             11
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0