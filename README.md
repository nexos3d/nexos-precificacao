# Nexos 3D · Precificação

Sistema de precificação de peças impressas em 3D.

- Importa XML de NF-e das compras de filamento (custo com frete, IPI e desconto)
- Cadastro de filamentos, impressoras e embalagens
- Cálculo por peça a partir do peso (g) e do tempo de impressão
- Preço sugerido para venda direta, Mercado Livre e Shopee

Página estática (`index.html`) com banco de dados no Supabase (projeto `nexos-precificacao`, org Nexos 3D). Login por link mágico no e-mail; só usuários convidados no painel do Supabase (Authentication → Users → Invite) conseguem entrar. Estrutura das tabelas em `supabase/schema.sql`.
