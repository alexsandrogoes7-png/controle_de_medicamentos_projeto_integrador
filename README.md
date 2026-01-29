Integrated Project: Home Medication Control
This application was developed as part of the Systems Analysis and Development (ADS) degree. The main goal is to assist the elderly and caregivers in managing medication routines, focusing on usability, accessibility, and offline functionality.

📋 About the Project
Many individuals struggle to maintain the regularity of complex medical treatments. Our app provides a simplified interface for registering medications, dosages, and schedules, ensuring the user never misses a dose.

✨ Features
Medication CRUD: Create, read, and delete medication records.

Local Persistence: Data saved in JSON format via SharedPreferences.

Accessible Interface: Design focused on high readability for elderly users.

Alert System: Local notifications to signal medication times.

🛠️ Tech Stack
Flutter & Dart (Framework and Language)

Provider (State Management)

SharedPreferences (Local Storage)

flutter_local_notifications (Scheduling Alerts)

⚠️ Technical Challenges & Current Status
The project is currently in the final testing phase (Week 7). The team's primary technical challenge is notification scheduling.

Technical Note: This is a common issue in the Flutter/Android ecosystem due to strict system permissions and lifecycle states (such as Doze Mode), which can prevent scheduled notifications from triggering while the app is in the background or the device is in power-saving mode. We are currently working on implementing exact alarms to mitigate this behavior.

👥 Equipe / Team
Ariéli Nazário

Juliane de Souza Pacheco

Alexsandro Goes dos Santos


Projeto Integrador: Controle de Medicamentos Doméstico
Este aplicativo foi desenvolvido como parte do curso de Análise e Desenvolvimento de Sistemas (ADS). O objetivo principal é auxiliar idosos e cuidadores no gerenciamento da rotina de medicamentos, focando em usabilidade, acessibilidade e funcionamento offline.

📋 Sobre o Projeto
Muitas pessoas enfrentam dificuldades em manter a regularidade de tratamentos complexos. Nosso app oferece uma interface simplificada para cadastro de remédios, dosagens e horários, garantindo que o usuário nunca perca uma dose.

✨ Funcionalidades
CRUD de Medicamentos: Cadastro, listagem e exclusão de remédios.

Persistência Local: Dados salvos em formato JSON via SharedPreferences.

Interface Acessível: Design focado em alta legibilidade para o público idoso.

Sistema de Alertas: Notificações locais para avisar o horário de cada fármaco.

🛠️ Tecnologias Utilizadas
Flutter & Dart (Framework e Linguagem)

Provider (Gerenciamento de Estado)

SharedPreferences (Armazenamento Local)

flutter_local_notifications (Agendamento de Alertas)

⚠️ Desafios Técnicos e Status Atual
Atualmente, o projeto encontra-se na fase final de testes (Semana 7). O maior desafio identificado pela equipe técnica é o agendamento das notificações.

Nota Técnica: Este é um problema comum no ecossistema Flutter/Android devido às rígidas permissões do sistema e aos ciclos de vida (como o Doze Mode), que podem impedir que notificações agendadas disparem enquanto o aplicativo está em segundo plano ou o aparelho está em economia de energia. Estamos trabalhando na implementação de alarmes de alta precisão (exact alarms) para mitigar esse comportamento.
