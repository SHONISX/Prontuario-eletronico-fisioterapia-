# Prontuário Eletrônico para Clínica de Fisioterapia

Projeto de extensão do curso de Engenharia de Software. O sistema reúne o cadastro de pacientes, as evoluções de atendimento e os comentários sobre cada evolução em um único prontuário. Em um ambiente de estágio, o aluno pode registrar o atendimento e o professor pode acompanhar o histórico e comentar na evolução correspondente.

## Funcionalidades

- Login com perfis de Professor e Aluno.
- Cadastro de colaboradores pelo perfil Professor.
- Cadastro, listagem e consulta de pacientes pelo ID.
- Registro e consulta de evoluções por paciente.
- Registro e consulta de comentários vinculados a cada evolução.

## Tecnologias

- **Interface:** HTML, CSS e JavaScript.
- **Servidor:** Java SE com `HttpServer`.
- **Banco de dados:** MySQL com acesso via JDBC e MySQL Connector/J.
- **Ambiente de desenvolvimento:** Visual Studio Code.

A interface envia as requisições para `http://localhost:8080`. O servidor Java acessa o banco local `bdclinica_fisio` na porta `3306`.

## Como executar no Windows

### 1. Prepare o ambiente

- Instale o JDK e as extensões **Extension Pack for Java** e **Live Server** no VS Code.
- Inicie o serviço do MySQL local.
- Adicione o JAR do **MySQL Connector/J** às dependências do projeto. No VS Code, use **Java Projects → Referenced Libraries** se o driver ainda não estiver configurado.

### 2. Prepare o banco de dados

No MySQL Workbench, conecte-se ao MySQL local e execute:

```sql
CREATE DATABASE IF NOT EXISTS bdclinica_fisio
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;
```

Na aba **Schemas**, defina `bdclinica_fisio` como o esquema padrão. Então abra e execute os scripts de estrutura nesta ordem:

| Ordem | Arquivo | Tabela criada |
|---|---|---|
| 1 | `bdclinica_fisio_usuarios.sql` | `usuarios` |
| 2 | `bdclinica_fisio_pacientes.sql` | `pacientes` |
| 3 | `bdclinica_fisio_evolucoes.sql` | `evolucoes` |
| 4 | `bdclinica_fisio_comentarios.sql` | `comentarios` |

Cada evolução pertence a um paciente e tem um colaborador como autor. Cada comentário pertence a uma evolução e também tem um colaborador como autor.

Se o banco estiver vazio, crie o primeiro Professor para testar o login. Troque `SENHA_DE_TESTE` por uma senha exclusiva para a demonstração antes de executar:

```sql
INSERT INTO bdclinica_fisio.usuarios (nome, email, senha, tipo)
VALUES ('Professor Demo', 'professor@exemplo.com', 'SENHA_DE_TESTE', 'Professor');
```

### 3. Inicie o servidor no VS Code

1. Na primeira execução, configure a variável de ambiente `DB_PASSWORD` nas variáveis de usuário do Windows com a senha do MySQL local. O projeto usa o usuário `root` por padrão. Se o VS Code já estiver aberto, feche-o e abra-o novamente para carregar a variável.
2. Abra a pasta do projeto no VS Code e localize o arquivo `Server.java`.
3. Clique em **Run Java** acima do método `main`.
4. Aguarde a mensagem de inicialização do servidor na porta `8080`.

Nas próximas execuções, com o MySQL ativo e o ambiente configurado, basta abrir `Server.java` e clicar em **Run Java**.

### 4. Abra a interface

Clique com o botão direito em `index.html` e selecione **Open with Live Server**. Entre com o e-mail e a senha do Professor cadastrado na tabela `usuarios`.

