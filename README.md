# 🤖 Automação de Testes – Sauce Demo + API

[![Testes Robot Framework](https://github.com/DevNayaraVieiraa/robot-saucedemo/actions/workflows/robot.yml/badge.svg)](https://github.com/DevNayaraVieiraa/robot-saucedemo/actions/workflows/robot.yml)

Projeto de portfólio com testes automatizados **web** e de **API** usando **Robot Framework**, rodando automaticamente no **GitHub Actions**.

📊 **Relatório da última execução:** https://devnayaravieiraa.github.io/robot-saucedemo/

## 🧪 Cenários

| ID | Suíte | Cenário |
|----|-------|---------|
| CT01 | Login | Login com usuário válido |
| CT02 | Login | Login com senha inválida |
| CT03 | Login | Login com usuário bloqueado |
| CT04 | Login | Login com campos vazios |
| CT05 | Compra | Adicionar dois produtos ao carrinho |
| CT06 | Compra | Remover produto do carrinho |
| CT07 | Compra | Finalizar compra com sucesso |
| CT08 | Compra | Checkout sem dados obrigatórios |
| CT09 | API | Listar posts (GET) |
| CT10 | API | Buscar post por id (GET) |
| CT11 | API | Criar post (POST) |
| CT12 | API | Post inexistente retorna 404 |

## 🛠️ Tecnologias

- Robot Framework
- SeleniumLibrary (testes web, Chrome headless)
- RequestsLibrary (testes de API REST)
- GitHub Actions (CI) + GitHub Pages (relatório)

## 📁 Estrutura

```
resources/saucedemo.resource   # keywords e variáveis reutilizáveis
tests/login.robot              # testes de login
tests/compra.robot             # carrinho e checkout
tests/api.robot                # testes de API
.github/workflows/robot.yml    # pipeline de CI
```

## ▶️ Como rodar

```bash
pip install -r requirements.txt
robot --outputdir results tests            # todos os testes
robot --outputdir results --include api tests   # só API
```

Os resultados ficam em `results/report.html`.

## 👩‍💻 Autora

**Nayara Vieira** – Analista de QA
[LinkedIn](https://www.linkedin.com/in/nayaravieira-pcd/) · [Portfólio](https://dev-nayara-vieira.netlify.app)
