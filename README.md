# SellOut EasyTrack (Projeto Vencedor do NEXT - FIAP em 2025)




## 🚀 Sobre o Projeto

**SellOut EasyTrack** é uma aplicação desktop robusta desenvolvida em Java, projetada para otimizar a gestão de vendas. Com uma interface intuitiva e moderna, construída com FlatLaf, o sistema permite o controle completo do ciclo de vida das vendas, desde o registro até a análise detalhada. Ele se integra a um banco de dados MySQL para persistência de dados e utiliza a linguagem R para gerar visualizações gráficas dinâmicas, oferecendo insights valiosos sobre o desempenho de vendas.

Este projeto é ideal para pequenas e médias empresas que buscam uma solução eficiente para monitorar e analisar suas operações de vendas.




## ✨ Funcionalidades Principais

- **Gestão Completa de Vendas:** Crie, visualize, atualize e exclua registros de vendas de forma eficiente.
- **Dashboard Interativo:** Obtenha uma visão geral do desempenho de vendas com gráficos e métricas gerados dinamicamente através da integração com R.
- **Relatórios Detalhados:** Gere relatórios abrangentes para análises aprofundadas e tomada de decisões estratégicas.
- **Persistência de Dados:** Todos os dados são armazenados de forma segura em um banco de dados MySQL.
- **Interface de Usuário Moderna:** Desfrute de uma experiência de usuário agradável e intuitiva, graças à biblioteca FlatLaf.




## 🛠️ Tecnologias e Ferramentas

O projeto SellOut EasyTrack é construído com um conjunto robusto de tecnologias para garantir performance, escalabilidade e uma ótima experiência de usuário:

-   **Linguagem de Programação:** Java 11
-   **Gerenciamento de Dependências:** Apache Maven
-   **Banco de Dados:** MySQL (com `mysql-connector-j` para conexão)
-   **Interface Gráfica (UI):** FlatLaf (para um design moderno e plano)
-   **Testes:** JUnit 5
-   **Análise de Dados e Gráficos:** Integração com a linguagem R para visualizações de dados.




## ⚙️ Como Rodar o Projeto

Para colocar o SellOut EasyTrack em funcionamento em sua máquina, siga os passos abaixo:

### Pré-requisitos

Certifique-se de ter os seguintes softwares instalados e configurados:

-   **Java Development Kit (JDK) 11 ou superior:** Essencial para compilar e executar a aplicação Java.
-   **Apache Maven:** Utilizado para gerenciar as dependências do projeto e o processo de build.
-   **Servidor MySQL:** O banco de dados onde as informações de vendas serão armazenadas. Você pode usar o MySQL Community Server, XAMPP, WAMP, MAMP ou Docker.
-   **R (Linguagem de Programação Estatística):** Necessário para a geração dos gráficos e relatórios. Baixe em [https://cran.r-project.org/](https://cran.r-project.org/).
-   **RStudio (Opcional, mas recomendado):** Facilita a instalação de pacotes R e a execução de scripts. Baixe em [https://posit.co/downloads/](https://posit.co/downloads/).

### Configuração do Banco de Dados

1.  **Execute o Script SQL:**
    O projeto inclui um script SQL completo para configurar o banco de dados, versionado no arquivo [`SellOutEasyTrack_SQL.sql`](SellOutEasyTrack_SQL.sql). Abra seu cliente MySQL (MySQL Workbench, DBeaver, linha de comando, etc.) e execute o conteúdo desse arquivo:
    ```bash
    mysql -u root -p < SellOutEasyTrack_SQL.sql
    ```
    (Ou execute o conteúdo do arquivo pelo seu cliente MySQL.)
    Este script irá criar o banco de dados `SellOutEasyTrack_SQL`, a tabela `vendas`, um usuário `sellout_user` (com a senha que você definir no `.env`) e conceder as permissões necessárias. Ele também insere dados de exemplo e cria views e procedures úteis.

2.  **Configure as Credenciais do Banco de Dados no `.env`:**
    Copie `.env.example` para `.env` na raiz do projeto e preencha com as mesmas credenciais do script SQL. `DBConnection.java` já lê `DB_URL`, `DB_USER` e `DB_PASSWORD` desse arquivo — nada de senha no código:
    ```bash
    cp .env.example .env
    ```
    ```dotenv
    DB_URL=jdbc:mysql://localhost:3306/SellOutEasyTrack_SQL?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=America/Sao_Paulo
    DB_USER=sellout_user
    DB_PASSWORD=<a senha que você usou no CREATE USER>
    DB_NAME=SellOutEasyTrack_SQL
    ```
    **Importante:** se você optou por usar o usuário `root` (não recomendado para produção), ajuste `DB_USER` e `DB_PASSWORD` conforme sua configuração. O `.env` está no `.gitignore`: nunca comite esse arquivo.

### Configuração do R

1.  **Instale os Pacotes R Necessários:**
    O projeto utiliza a linguagem R para gerar gráficos. É crucial que os pacotes R necessários estejam instalados em seu ambiente R. Abra o R ou RStudio e execute o seguinte comando para instalar os pacotes essenciais:
    ```R
    install.packages("ggplot2")
    install.packages("dplyr")
    install.packages("jsonlite")
    # Verifique os scripts R (temp_graph_script.R, teste_grafico.R) para quaisquer outros pacotes específicos.
    ```
    Você também pode executar o script `install-r-script.r` (se presente no projeto) para garantir que todas as dependências R sejam instaladas automaticamente.

### Compilação e Execução

1.  **Navegue até o Diretório do Projeto:**
    Abra seu terminal ou prompt de comando e navegue até o diretório raiz do projeto `SellOutEasyTrack` (onde o arquivo `pom.xml` está localizado):
    ```bash
    cd /caminho/para/o/seu/projeto/SellOutEasyTrack
    ```

2.  **Compile o Projeto com Maven:**
    Execute o seguinte comando para compilar o projeto e baixar todas as dependências Java:
    ```bash
    mvn clean install
    ```

3.  **Execute a Aplicação:**
    Após a compilação bem-sucedida, você pode iniciar a aplicação principal:
    ```bash
    mvn exec:java -Dexec.mainClass="Main"
    ```
    Alternativamente, para criar um arquivo JAR executável e rodá-lo (útil para distribuição):
    ```bash
    mvn package
    java -jar target/SellOutEasy-1.0-SNAPSHOT-jar-with-dependencies.jar
    ```
    (O nome exato do arquivo JAR pode variar ligeiramente dependendo da versão e do `artifactId` configurado no `pom.xml`)

Com esses passos, a aplicação SellOut EasyTrack estará pronta para ser utilizada em seu ambiente local.

## 📦 Executável Windows (.exe)

Na raiz do repositório há dois binários pré-compilados com o Launch4j a partir de `config.xml`:

- `SellOutEasyTrack.exe` (cerca de 8,4 MB) — versão normal;
- `SellOutEasyTrack_debug.exe` (cerca de 8,4 MB) — versão de depuração.

A página `index.html` oferece o `SellOutEasyTrack.exe` para download (botões "Baixar Agora").

**Recomendação para uma rodada futura:** remover os dois `.exe` do repositório e distribuir o executável pelas Releases do GitHub, gerado por CI a partir do `mvn package`. **Nesta rodada os arquivos não foram apagados.**

> Atenção: o `config.xml` atual aponta para caminhos absolutos da máquina de quem gerou o `.exe` (por exemplo, `/home/kevin/Work/fiap/SellOutEasyTrack/...` para o JAR, o `.exe` de saída e o `icon.ico`). Por isso o executável **não é reproduzível** a partir de um clone limpo sem ajustar esses caminhos para caminhos relativos. Corrigir isso faz parte da mesma rodada futura.

## 🐳 Banco de dados com Docker

A pasta `docker/` traz uma alternativa ao MySQL instalado na máquina:

- `docker-compose.yaml` — sobe MySQL 8.0 (container `sellouteasytrack_db`, porta 3306) com as variáveis do `.env`;
- `docker/.env.example` — copie para `docker/.env` e preencha `DB_PASSWORD` (o `.env` está no `.gitignore`; nunca comite valores reais);
- `docker/init.sql` — cria a tabela `vendas` (mesmo esquema do `SellOutEasyTrack_SQL.sql`), o seed com 10 registros e as 2 views, na primeira subida do container.

```bash
cp docker/.env.example docker/.env   # preencha DB_PASSWORD
docker compose -f docker/docker-compose.yaml up -d
```

> ✅ Correção aplicada (branch `fix/hermes-linkedin`): o `docker-compose.yaml` agora monta o arquivo `./init.sql:/docker-entrypoint-initdb.d/init.sql` — não existe pasta `docker/init/`, então o mount anterior (`./init:/docker-entrypoint-initdb.d`) nunca executava o script e o banco subia vazio. Com a correção, o `init.sql` roda na primeira subida do container.
>
> ⚠️ Divergências conhecidas (não corrigidas nesta rodada — precisam de decisão da equipe):
>
> 1. ✅ Esquema alinhado (branch `fix/hermes-linkedin`): o `docker/init.sql` foi reescrito a partir do `SellOutEasyTrack_SQL.sql` — mesma tabela `vendas` (`quantidade`, `valor_unitario`), os 10 registros de exemplo e as 2 views. Sem `USE` fixo e sem criar usuário: o banco e o usuário são os do compose (`MYSQL_DATABASE` / `MYSQL_USER`). As procedures do script versionado não entram no `init.sql` (blocos `DELIMITER` não são seguros no init do container) e continuam disponíveis no script versionado para uso manual.
> 2. O compose lê o `.env` de dentro de `docker/` (`env_file: ./.env`, resolvido em relação à pasta `docker/`), não o `.env` da raiz do projeto citado no passo 2 acima. Se você usa o Docker, preencha o `docker/.env`.

## ⚠️ Limitações conhecidas

- **Sem testes automatizados no momento:** o README cita JUnit 5, mas não há nenhum teste em `src/` (nenhuma anotação `@Test` encontrada na branch `main`). Rodar `mvn test` não executa testes. Adicionar testes é pendência para uma próxima rodada.
- **Fotos da equipe (`Profile-pictures/`):** as 5 fotos foram apagadas (PR de segurança #9, incorporado nesta branch) e as tags `<img>` da seção "A Equipe por Trás do SellOut EasyTrack" no `index.html` foram substituídas por círculos neutros com as iniciais de cada membro (AF, AC, KB, RA, YK) — sem foto de pessoa e sem imagem externa. Para voltar a exibir fotos, a equipe precisa fornecer novas imagens e atualizar as tags.
- **Script SQL versionado:** o arquivo `SellOutEasyTrack_SQL.sql` foi criado nesta rodada a partir do bloco SQL que estava colado no README, com normalização de formatação (remoção da indentação da lista, troca dos escapes `\'`/`\"` — artefatos da colagem — por aspas simples/duplas, e cabeçalho próprio). O conteúdo (banco, tabela, usuário, dados de exemplo, views e procedures) é o mesmo do README.


## 🤝 Autores

| Nome             | LinkedIn |
|------------------|----------|
| Yasmin Kimura    | [LinkedIn](https://www.linkedin.com/in/yasmin-kimura-b374b72b7/) |
| André Flores     | [LinkedIn](https://www.linkedin.com/in/andréflores/) |
| Roger Alencar    | [LinkedIn](https://www.linkedin.com/in/roger-alencar-it/) |
| **Kevin Benevides** | [LinkedIn](https://www.linkedin.com/in/kevinbenevidesdasilva/) |
| Arthur Corrêa | [LinkedIn](https://www.linkedin.com/in/arthurceicorrea/) |


