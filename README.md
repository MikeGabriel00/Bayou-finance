# Bayou Finance
1. Envie todos os arquivos desta pasta para a raiz de um repositório GitHub. Settings > Pages > Deploy from a branch > main / root.
2. No Supabase, execute supabase.sql no SQL Editor. Crie dois usuários em Authentication > Users. Gere um UUID para o casal e execute as duas instruções comentadas no final do SQL, substituindo os UUIDs pelos reais.
3. Em config.js, preencha URL, chave pública anon/publishable e UUID do casal. Nunca use service_role. Publique novamente.
4. Abra Configurações no site e entre com o e-mail e senha cadastrados. A base remota começa vazia. A demonstração local permanece separada. Recarregue para receber alterações de outro dispositivo. Conflitos de revisão bloqueiam gravações; exporte backup antes de recarregar.

Sem configuração, funciona localmente. Para testar em localhost: python -m http.server 8000. Abra http://localhost:8000.

Esta versão usa HTML/CSS/JS, não React. O armazenamento remoto usa um documento JSON por casal com RLS, não o esquema ERP normalizado. A integração remota não foi testada com um projeto real. Não há parcelamento, recorrências, divisão proporcional nem liquidação de faturas. Não use como única fonte de registros financeiros. As imagens decorativas são recortes da referência fornecida.
