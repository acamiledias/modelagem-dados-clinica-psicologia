# 🧠 Modelagem de Dados: Sistema de Gestão para Clínica de Psicologia

## 📌 Sobre o Projeto
Este projeto apresenta a arquitetura completa de banco de dados para um sistema de gestão clínica. O objetivo central é traduzir regras rigorosas do conselho de classe e da ética terapêutica em modelagem de dados, garantindo a rastreabilidade do histórico do paciente e o isolamento de dados sensíveis.

---

## 🏗️ 1. Regras de Negócio e Contexto

A clínica necessita centralizar seus atendimentos, respeitando as seguintes premissas:
* **RN01 – Terapeuta:** Identificado pelo CRP, com especialidade e status (Ativo, Férias, Desligado).
* **RN02 – Paciente:** Identificado pelo CPF. Possui um Fichário **único** de acompanhamento.
* **RN03 – Vínculo Terapêutico:** O atendimento exige um Vínculo formal. O paciente tem no máximo um vínculo ativo por vez. O encerramento exige registro do motivo (Alta, Abandono, Transferência).
* **RN04 e RN05 – Sessões e Evolução:** Agendamentos exigem Vínculo Ativo. As notas de evolução são restritas à sessão, que possui data, horário e modalidade.
* **RN06 – Ciclo da Sessão:** Segue obrigatoriamente o fluxo: Agendada -> (Realizada, Cancelada ou Falta).

---

## 🧩 2. Modelo Conceitual (Visão de Negócio)

A abstração inicial define a dinâmica clínica sem jargões técnicos:
* **TERAPEUTA** *estabelece* **VÍNCULO:** Múltiplos tratamentos conduzidos, mas cada contrato pertence a um único profissional.
* **PACIENTE** *recebe* **VÍNCULO:** Ciclos de atendimento únicos ao longo da vida.
* **PACIENTE** *possui* **FICHÁRIO:** Relação biunívoca (1:1). Repositório exclusivo de saúde.
* **VÍNCULO** *gera* **SESSÃO:** O vínculo ativo é o "guarda-chuva" dos encontros. Garante o histórico mesmo se houver troca de terapeuta.

<img width="1280" height="670" alt="Modelo Conceitual - Terapia" src="https://github.com/user-attachments/assets/0fd45fa3-43f2-4008-8a92-4ea84d95f265" />

---

## 📊 3. Modelo Lógico

A arquitetura lógica foi desenhada para eliminar redundâncias. A tabela `SESSAO` se conecta exclusivamente ao `VINCULO`, impedindo agendamentos órfãos e quebras de rastreabilidade.

<img width="3663" height="7052" alt="Modelo Lógico - Terapia" src="https://github.com/user-attachments/assets/b33150b9-e97c-48d2-a67a-966290dc15e6" />

---

## 💻 4. Implementação Física (MySQL)

Script DDL (Data Definition Language) utilizado para erguer a estrutura com restrições (`UNIQUE`, `ENUMs` e `Foreign Keys` rigorosas).

CREATE DATABASE IF NOT EXISTS clinica_psicologia;
USE clinica_psicologia;

-- 1. Tabela TERAPEUTA
CREATE TABLE TERAPEUTA (
    id_terapeuta INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    crp VARCHAR(20) UNIQUE NOT NULL,
    especialidade VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    status ENUM('Ativo', 'Férias', 'Desligado') DEFAULT 'Ativo' NOT NULL
);

-- 2. Tabela PACIENTE
CREATE TABLE PACIENTE (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    data_admissao DATE NOT NULL
);

-- 3. Tabela FICHARIO (Relação 1:1 com Paciente)
CREATE TABLE FICHARIO (
    id_fichario INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT UNIQUE NOT NULL, 
    plano_saude VARCHAR(50),
    convenio_numero VARCHAR(50),
    tipo_sanguineo VARCHAR(3),
    alergias TEXT,
    medicamentos_uso TEXT,
    historico_familiar TEXT,
    queixa_principal TEXT,
    estado_civil VARCHAR(30),
    escolaridade VARCHAR(50),
    data_abertura DATE NOT NULL,
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente) ON DELETE CASCADE
);

-- 4. Tabela VINCULO
CREATE TABLE VINCULO (
    id_vinculo INT AUTO_INCREMENT PRIMARY KEY,
    id_terapeuta INT NOT NULL,
    id_paciente INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    status_vinculo ENUM('Ativo', 'Encerrado') DEFAULT 'Ativo' NOT NULL,
    motivo_encerramento ENUM('Alta', 'Abandono', 'Transferência', 'N/A') DEFAULT 'N/A',
    FOREIGN KEY (id_terapeuta) REFERENCES TERAPEUTA(id_terapeuta) ON DELETE RESTRICT,
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente) ON DELETE CASCADE
);

-- 5. Tabela SESSAO 
CREATE TABLE SESSAO (
    id_sessao INT AUTO_INCREMENT PRIMARY KEY,
    id_vinculo INT NOT NULL,
    data_hora DATETIME NOT NULL,
    duracao_min INT DEFAULT 50 NOT NULL,
    modalidade ENUM('Presencial', 'Remota') NOT NULL,
    status_sessao ENUM('Agendada', 'Realizada', 'Cancelada', 'Falta') DEFAULT 'Agendada' NOT NULL,
    notas_evolucao TEXT,
    valor_cobrado DECIMAL(10, 2),
    FOREIGN KEY (id_vinculo) REFERENCES VINCULO(id_vinculo) ON DELETE RESTRICT
);

<img width="906" height="938" alt="image" src="https://github.com/user-attachments/assets/5877a8e7-b8b6-4220-8cff-da917f638645" />

Para validar a robustez da arquitetura, dados fictícios foram inseridos para testar o comportamento do SGBD diante de uma violação da regra de negócio (Tentativa de criar dois fichários para um mesmo paciente).

-- Inserção de dados básicos e criação do PRIMEIRO fichário
INSERT INTO TERAPEUTA (nome, crp, especialidade, email, status) VALUES ('Dra. Ana Lúcia', '12345/SP', 'TCC', 'ana@clinica.com', 'Ativo');
INSERT INTO PACIENTE (nome, data_nascimento, cpf, email, telefone, data_admissao) VALUES ('Carlos Eduardo', '1990-05-20', '11122233344', 'carlos@email.com', '11999999999', '2026-06-02');
INSERT INTO FICHARIO (id_paciente, plano_saude, data_abertura) VALUES (1, 'Unimed', '2026-06-02');
INSERT INTO VINCULO (id_terapeuta, id_paciente, data_inicio, status_vinculo) VALUES (1, 1, '2026-06-02', 'Ativo');
INSERT INTO SESSAO (id_vinculo, data_hora, modalidade, status_sessao) VALUES (1, '2026-06-05 14:00:00', 'Presencial', 'Agendada');

<img width="650" height="936" alt="image" src="https://github.com/user-attachments/assets/828452d2-48ac-4b58-bb7f-f59cc246efb7" />


**🛑 TESTE DE ESTRESSE:** Tentativa de inserir o SEGUNDO fichário para o paciente ID 1
INSERT INTO FICHARIO (id_paciente, plano_saude, data_abertura) VALUES (1, 'SulAmérica', '2026-06-03');

Resultado do Teste: O banco de dados bloqueou a transação instantaneamente, devolvendo:

**Error Code: 1062. Duplicate entry '1' for key 'fichario.id_paciente'**

<img width="911" height="26" alt="image" src="https://github.com/user-attachments/assets/526f7053-7445-4901-96b3-043b3cfe6dc7" />


Conclusão: A restrição estrutural (1:1) foi perfeitamente executada a nível de banco de dados, protegendo o sistema contra fragmentação de prontuários clínicos.
