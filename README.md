# Sistema Especialista Prolog - Recomendador de Trilhas Acadêmicas

## Descrição

Sistema especialista desenvolvido em Prolog para recomendar trilhas acadêmicas aos alunos de acordo com suas respostas a um questionário de perfil. O sistema considera características individuais e retorna recomendações de áreas como Inteligência Artificial, Ciência de Dados, Desenvolvimento Web, Segurança da Informação e Redes & Infraestrutura.

---

## Como executar

### 1. Organize os arquivos

Coloque todos os arquivos abaixo na mesma pasta:

- `base_conhecimento.pl`
- `motor_inferencia.pl`
- `interface.pl`
- `perfilteste1.pl`, `perfilteste2.pl`, `perfilteste3.pl` (simulações de usuários para teste)

### 2. Execução modo interativo (usuário responde na hora)

Abra o terminal, entre na pasta dos arquivos e execute o SWI-Prolog:

?- consult('interface.pl').
?- iniciar.

Responda cada pergunta apenas com `s` ou `n` (somente a letra em minúsculo, sem ponto).

---

### 3. Execução modo teste automatizado

Para testar respostas pré-definidas com os perfis de teste, execute:

?- consult('interface.pl'), consult('perfilteste1.pl').
?- executar_teste.

Troque `perfilteste1.pl` por `perfilteste2.pl` ou `perfilteste3.pl` se quiser analisar outros perfis de respostas.

---

## Estrutura dos arquivos

- `base_conhecimento.pl`: Base de conhecimento — trilhas, perguntas, perfis.
- `motor_inferencia.pl`: Motor de inferência e lógica de recomendação.
- `interface.pl`: Interface de interação com usuário, fluxo do sistema.
- `perfiltesteX.pl`: Arquivos simulando respostas de usuários para testes automatizados.
- `README.md`: Você está aqui!

---

## Autores

- Alunos: Fernanda Costa Moraes, Eduardo dos Santos Rodrigues

---

## Observações finais

- O sistema aceita apenas respostas `s` ou `n` nos prompts.
- Perfis de teste ajudam o avaliador/professor a verificar sua lógica.
- Mantenha todos os arquivos no repositório.
