# Nexos 3D · Gestão

Sistema de gestão da Nexos 3D, em módulos:

- **Painel** com faturamento, lucro, resultado, orçamentos, canais, produtos mais vendidos, produção e estoque
- **Precificação** (⚡ orçamento rápido com PDF para o cliente e envio pelo WhatsApp; por arquivo STL/3MF, arquivo fatiado do Bambu ou medidas; peças, filamentos, impressoras, embalagens, configurações)
- **Catálogo** de produtos ligado às peças, com foto, SKU, estoque e preços por canal
- **Vendas** com itens, canal, taxas, frete, status e baixa de estoque
- **Financeiro**: receitas, custos e despesas, DRE simplificado e gráfico de 6 meses

Precificação:

- Importa XML de NF-e das compras de filamento (custo com frete, IPI e desconto)
- Cadastro de filamentos, impressoras e embalagens
- Cálculo por peça a partir do peso (g) e do tempo de impressão
- Preço sugerido para venda direta, Mercado Livre e Shopee

Página estática (`index.html`) com banco de dados no Supabase (projeto `nexos-precificacao`, org Nexos 3D). Sem login: o acesso ao banco é público (qualquer pessoa com o endereço do site lê e grava). Estrutura das tabelas em `supabase/schema.sql`.
