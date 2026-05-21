SELECT
       b.COD_BANCO        AS COD_BANCO_TABELA_BANCO,
       b.CNPJ             AS CNPJ_BANCO,
       b.RAZAO_SOCIAL     AS RAZAO_SOCIAL_BANCO,
       b.NOME_FANTASIA    AS NOME_FANTASIA_BANCO,
       b.DATA_ABERTURA    AS DATA_ABERTURA_BANCO,
       b.DATA_FECHAMENTO  AS DATA_FECHAMENTO_BANCO,
       b.LOGRADOURO       AS LOGRADOURO_BANCO,
       a.COD_BANCO        AS COD_BANCO_TABELA_AGENCIA,
       a.COD_AGENCIA      AS COD_AGENCIA,
       a.NOME_AGENCIA     AS NOME_AGENCIA,
       a.LOGRADOURO       AS LOGRADOURO_AGENCIA,
       c.cod_banco        as cod_banco_tabela_cc,
       c.cod_agencia      as cod_agencia_tabela_cc,
       c.numero_conta     as numero_conta,
       c.data_abertura    as data_abertura_conta,
       c.nome_correntista as nome_do_cliente,
       c.limite_cheque    as cheque_especial
FROM    BANCO b,
        AGENCIA a,
        CONTA_CORRENTE c
WHERE    B.COD_BANCO     = A.COD_BANCO and
    b.cod_banco     = c.cod_banco and
    a.cod_agencia     = c.cod_agencia;
